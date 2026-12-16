// photoOrder.js - Deterministic per-game randomization of each persona's 3 photos.
// Keyed by (roomId, profileKey) so the 3 photos appear in a fresh random order each game
// while remaining consistent across polling, reloads, modals, dating phase, and game summary.

const ROOM_AVATARS_STORAGE_KEY = 'swipah_game_photo_avatars';

let memoryRoomId = null;
let memoryAvatarsByUrl = Object.create(null);
let memoryAvatarsByName = Object.create(null);

function hashSeed(str) {
  let h1 = 1779033703;
  let h2 = 3144134277;
  let h3 = 1013904242;
  let h4 = 2773480762;

  for (let i = 0; i < str.length; i++) {
    const k = str.charCodeAt(i);
    h1 = h2 ^ Math.imul(h1 ^ k, 597399067);
    h2 = h3 ^ Math.imul(h2 ^ k, 2869860233);
    h3 = h4 ^ Math.imul(h3 ^ k, 951274213);
    h4 = h1 ^ Math.imul(h4 ^ k, 2716044179);
  }

  h1 = Math.imul(h3 ^ (h1 >>> 18), 597399067);
  h2 = Math.imul(h4 ^ (h2 >>> 22), 2869860233);
  h3 = Math.imul(h1 ^ (h3 >>> 17), 951274213);
  h4 = Math.imul(h2 ^ (h4 >>> 19), 2716044179);

  return [
    (h1 ^ h2 ^ h3 ^ h4) >>> 0,
    (h2 ^ h1) >>> 0,
    (h3 ^ h1) >>> 0,
    (h4 ^ h1) >>> 0,
  ];
}

function createPrng(a, b, c, d) {
  return function nextRandom() {
    a |= 0;
    b |= 0;
    c |= 0;
    d |= 0;
    const t = (((a + b) | 0) + d) | 0;
    d = (d + 1) | 0;
    a = b ^ (b >>> 9);
    b = (c + (c << 3)) | 0;
    c = (c << 21) | (c >>> 11);
    c = (c + t) | 0;
    return (t >>> 0) / 4294967296;
  };
}

/**
 * Collect deduplicated, non-empty photo URLs for a profile in their current order.
 */
export function collectProfilePhotos(profile) {
  if (!profile) return [];
  const photos = [];
  if (profile.avatar_url) photos.push(profile.avatar_url);
  if (Array.isArray(profile.extra_photos)) {
    for (const url of profile.extra_photos) {
      if (url && !photos.includes(url)) {
        photos.push(url);
      }
    }
  }
  return photos;
}

/**
 * Returns the profile's photo URLs shuffled deterministically for the given game (roomId).
 * Sorting canonically before shuffling makes repeated calls idempotent.
 */
export function getShuffledProfilePhotos(profile, roomId) {
  const rawPhotos = collectProfilePhotos(profile);
  if (rawPhotos.length <= 1 || !roomId) {
    return rawPhotos;
  }

  const photos = [...rawPhotos].sort();
  const profileKey = String(
    profile.profile_id || profile.id || profile.slug || profile.name || photos[0]
  );

  const [a, b, c, d] = hashSeed(`${roomId}::${profileKey}`);
  const rand = createPrng(a, b, c, d);
  for (let w = 0; w < 8; w++) {
    rand();
  }

  for (let i = photos.length - 1; i > 0; i--) {
    const j = Math.floor(rand() * (i + 1));
    const tmp = photos[i];
    photos[i] = photos[j];
    photos[j] = tmp;
  }

  return photos;
}

/**
 * Returns a shallow copy of profile with avatar_url and extra_photos reordered for the game.
 */
export function applyGamePhotoOrderToProfile(profile, roomId) {
  if (!profile) return profile;
  const shuffled = getShuffledProfilePhotos(profile, roomId);
  if (shuffled.length === 0) return profile;
  return {
    ...profile,
    avatar_url: shuffled[0],
    extra_photos: shuffled.slice(1),
  };
}

function loadRoomAvatarMap(roomId) {
  if (memoryRoomId === roomId) {
    return { byUrl: memoryAvatarsByUrl, byName: memoryAvatarsByName };
  }

  memoryRoomId = roomId;
  memoryAvatarsByUrl = Object.create(null);
  memoryAvatarsByName = Object.create(null);

  if (typeof window !== 'undefined' && window.localStorage) {
    try {
      const raw = window.localStorage.getItem(ROOM_AVATARS_STORAGE_KEY);
      if (raw) {
        const parsed = JSON.parse(raw);
        if (parsed && parsed.roomId === roomId) {
          if (parsed.byUrl && typeof parsed.byUrl === 'object') {
            Object.assign(memoryAvatarsByUrl, parsed.byUrl);
          }
          if (parsed.byName && typeof parsed.byName === 'object') {
            Object.assign(memoryAvatarsByName, parsed.byName);
          }
        }
      }
    } catch (_) {
      // Ignore storage access/parse errors
    }
  }

  return { byUrl: memoryAvatarsByUrl, byName: memoryAvatarsByName };
}

function saveRoomAvatarMap(roomId, map) {
  if (typeof window === 'undefined' || !window.localStorage) return;
  try {
    window.localStorage.setItem(
      ROOM_AVATARS_STORAGE_KEY,
      JSON.stringify({
        roomId,
        byUrl: map.byUrl,
        byName: map.byName,
      })
    );
  } catch (_) {
    // Ignore storage quota/access errors
  }
}

/**
 * Applies the per-game randomized photo order to all profiles, matches, and date history
 * returned by fetch_game_round_state.
 */
export function applyGamePhotoOrderToState(state, fallbackRoomId = null) {
  if (!state || typeof state !== 'object') return state;
  const roomId = state.room?.id || fallbackRoomId;
  if (!roomId) return state;

  const avatarMap = loadRoomAvatarMap(roomId);
  let mapDirty = false;

  const reorderAndRemember = (profile) => {
    if (!profile) return profile;
    const originalAvatar = profile.avatar_url;
    const updated = applyGamePhotoOrderToProfile(profile, roomId);
    if (updated?.avatar_url) {
      if (originalAvatar && avatarMap.byUrl[originalAvatar] !== updated.avatar_url) {
        avatarMap.byUrl[originalAvatar] = updated.avatar_url;
        mapDirty = true;
      }
      if (profile.name && avatarMap.byName[profile.name] !== updated.avatar_url) {
        avatarMap.byName[profile.name] = updated.avatar_url;
        mapDirty = true;
      }
    }
    return updated;
  };

  const profiles = Array.isArray(state.profiles)
    ? state.profiles.map(reorderAndRemember)
    : state.profiles;

  const my_matches = Array.isArray(state.my_matches)
    ? state.my_matches.map(reorderAndRemember)
    : state.my_matches;

  if (mapDirty) {
    saveRoomAvatarMap(roomId, avatarMap);
  }

  const my_date_history = Array.isArray(state.my_date_history)
    ? state.my_date_history.map((entry) => {
        if (!entry) return entry;
        if (Array.isArray(entry.extra_photos) && entry.extra_photos.length > 0) {
          const shuffled = getShuffledProfilePhotos(entry, roomId);
          return shuffled.length > 0 ? { ...entry, avatar_url: shuffled[0] } : entry;
        }
        const mappedAvatar =
          (entry.avatar_url && avatarMap.byUrl[entry.avatar_url]) ||
          (entry.profile_name && avatarMap.byName[entry.profile_name]);
        return mappedAvatar ? { ...entry, avatar_url: mappedAvatar } : entry;
      })
    : state.my_date_history;

  return {
    ...state,
    profiles,
    my_matches,
    my_date_history,
  };
}
