import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import {
  collectProfilePhotos,
  getShuffledProfilePhotos,
  applyGamePhotoOrderToProfile,
  applyGamePhotoOrderToState,
} from './src/photoOrder.js';

const sampleProfile = {
  id: '11111111-2222-3333-4444-555555555555',
  slug: 'luna-starweaver',
  name: 'Luna Starweaver',
  avatar_url: '/profiles/luna-starweaver.jpg',
  extra_photos: ['/profiles/luna-starweaver-2.jpg', '/profiles/luna-starweaver-3.jpg'],
};

const sampleProfile2 = {
  id: 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee',
  slug: 'chad-thunderclout',
  name: 'Chad Thunderclout',
  avatar_url: '/profiles/chad-thunderclout.jpg',
  extra_photos: ['/profiles/chad-thunderclout-2.jpg', '/profiles/chad-thunderclout-3.jpg'],
};

console.log('🧪 Testing per-game persona photo randomization...\n');

// 1. No roomId -> preserves original order
assert.deepEqual(getShuffledProfilePhotos(sampleProfile, null), [
  '/profiles/luna-starweaver.jpg',
  '/profiles/luna-starweaver-2.jpg',
  '/profiles/luna-starweaver-3.jpg',
]);
console.log('1. ✓ Preserves original order when no roomId is provided');

// 2. Single-photo / empty-photo / duplicate edge cases
assert.deepEqual(
  getShuffledProfilePhotos({ id: 'p1', avatar_url: '/a.jpg', extra_photos: [] }, 'room-1'),
  ['/a.jpg']
);
assert.deepEqual(
  getShuffledProfilePhotos({ id: 'p2', avatar_url: null, extra_photos: [] }, 'room-1'),
  []
);
assert.deepEqual(
  collectProfilePhotos({ id: 'p3', avatar_url: '/a.jpg', extra_photos: ['/a.jpg', '/b.jpg', ''] }),
  ['/a.jpg', '/b.jpg']
);
console.log('2. ✓ Handles single-photo, empty-photo, and duplicate URLs safely');

// 3. Deterministic within the same game & idempotent when applied repeatedly
const roomA = crypto.randomUUID();
const order1 = getShuffledProfilePhotos(sampleProfile, roomA);
const order2 = getShuffledProfilePhotos(sampleProfile, roomA);
assert.deepEqual(order1, order2, 'Same game must return identical photo order');
assert.equal(order1.length, 3);
assert.deepEqual([...order1].sort(), [
  '/profiles/luna-starweaver-2.jpg',
  '/profiles/luna-starweaver-3.jpg',
  '/profiles/luna-starweaver.jpg',
]);

const appliedOnce = applyGamePhotoOrderToProfile(sampleProfile, roomA);
const appliedTwice = applyGamePhotoOrderToProfile(appliedOnce, roomA);
assert.deepEqual(appliedOnce, appliedTwice, 'Reordering must be idempotent');
console.log('3. ✓ Deterministic within a game and idempotent on repeated application');

// 4. Consistent across profiles (id), my_matches (profile_id), and my_date_history
const rawState = {
  room: { id: roomA, status: 'in_progress', current_round: 2 },
  profiles: [sampleProfile, sampleProfile2],
  my_matches: [
    {
      profile_id: sampleProfile.id,
      slug: sampleProfile.slug,
      name: sampleProfile.name,
      avatar_url: sampleProfile.avatar_url,
      extra_photos: sampleProfile.extra_photos,
    },
  ],
  my_date_history: [
    {
      round_number: 1,
      profile_name: sampleProfile.name,
      occupation: 'Astrology Influencer',
      avatar_url: sampleProfile.avatar_url,
      date_outcome: 'great',
      date_points: 1000,
    },
  ],
};

const orderedState = applyGamePhotoOrderToState(rawState);
assert.equal(
  orderedState.profiles[0].avatar_url,
  orderedState.my_matches[0].avatar_url,
  'Profile and match should share the same lead photo in a game'
);
assert.deepEqual(
  orderedState.profiles[0].extra_photos,
  orderedState.my_matches[0].extra_photos,
  'Profile and match should share the same extra_photos order in a game'
);
assert.equal(
  orderedState.my_date_history[0].avatar_url,
  orderedState.profiles[0].avatar_url,
  'Date history should show the same lead photo used during the game'
);
// Re-applying to already-ordered state should produce identical state
assert.deepEqual(applyGamePhotoOrderToState(orderedState), orderedState);
console.log('4. ✓ Consistent across profiles, matches, and date history');

// 5. Uniform random distribution across all 6 permutations across many games
const TRIALS = 6000;
const permCounts = new Map();
const firstPhotoCounts = new Map();

for (let i = 0; i < TRIALS; i++) {
  const roomId = crypto.randomUUID();
  const photos = getShuffledProfilePhotos(sampleProfile, roomId);
  const key = photos.join('|');
  permCounts.set(key, (permCounts.get(key) || 0) + 1);
  firstPhotoCounts.set(photos[0], (firstPhotoCounts.get(photos[0]) || 0) + 1);
}

assert.equal(permCounts.size, 6, `Expected all 6 permutations, saw ${permCounts.size}`);
for (const [perm, count] of permCounts.entries()) {
  assert(
    count > 850 && count < 1150,
    `Permutation ${perm} out of uniform range: ${count}/${TRIALS}`
  );
}
assert.equal(firstPhotoCounts.size, 3, 'All 3 photos should appear first');
for (const [url, count] of firstPhotoCounts.entries()) {
  assert(
    count > 1800 && count < 2200,
    `Lead photo ${url} out of uniform range: ${count}/${TRIALS}`
  );
}
console.log('5. ✓ Uniformly distributes all 6 permutations across 6,000 games:');
for (const [url, count] of firstPhotoCounts.entries()) {
  console.log(`   - Lead ${url}: ${count}/${TRIALS} (${((count / TRIALS) * 100).toFixed(1)}%)`);
}

// 6. Independent ordering across different personas within the same game
let sameLeadCount = 0;
for (let i = 0; i < 600; i++) {
  const roomId = crypto.randomUUID();
  const p1Idx = [
    '/profiles/luna-starweaver.jpg',
    '/profiles/luna-starweaver-2.jpg',
    '/profiles/luna-starweaver-3.jpg',
  ].indexOf(getShuffledProfilePhotos(sampleProfile, roomId)[0]);
  const p2Idx = [
    '/profiles/chad-thunderclout.jpg',
    '/profiles/chad-thunderclout-2.jpg',
    '/profiles/chad-thunderclout-3.jpg',
  ].indexOf(getShuffledProfilePhotos(sampleProfile2, roomId)[0]);
  if (p1Idx === p2Idx) sameLeadCount++;
}
assert(
  sameLeadCount > 140 && sameLeadCount < 260,
  `Expected ~200/600 independent matches, got ${sameLeadCount}`
);
console.log(`6. ✓ Different personas shuffle independently within the same game (${sameLeadCount}/600 coincident lead index)`);

console.log('\n✅ All photo order tests passed!');
