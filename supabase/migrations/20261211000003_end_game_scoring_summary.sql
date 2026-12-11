-- Migration: 20261211000003_end_game_scoring_summary.sql
-- 1. Enforce 10-round cap & total-wipeout ending on the real resolve_player_date RPC (and drop unused complete_player_date)
-- 2. Add host-only end_game RPC that transitions the room to 'completed' so all players see the Scoring Summary
-- 3. Enrich fetch_game_round_state with per-player outcome breakdowns (great/good/bad/murdered_by_name) and my_date_history

DROP FUNCTION IF EXISTS public.complete_player_date(UUID, UUID);

-- 1. Update resolve_player_date to cap games at 10 rounds and end cleanly if all players are murdered
CREATE OR REPLACE FUNCTION public.resolve_player_date(
    p_room_id UUID,
    p_profile_id UUID DEFAULT NULL
)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth, pg_temp
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_room public.rooms%ROWTYPE;
    v_player public.room_players%ROWTYPE;
    v_match public.player_round_matches%ROWTYPE;
    v_uncompleted_dates INT;
    v_next_round INT;
    v_round_advanced BOOLEAN := false;
    v_outcome TEXT := NULL;
    v_points INT := 0;
    v_alive_count INT := 0;
    v_max_rounds CONSTANT INT := 10;
BEGIN
    SELECT * INTO v_room FROM public.rooms WHERE id = p_room_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Room not found';
    END IF;

    IF v_room.status != 'in_progress' THEN
        RAISE EXCEPTION 'Game is not in progress';
    END IF;

    IF v_room.round_phase != 'dating' THEN
        RAISE EXCEPTION 'Game is not in dating phase';
    END IF;

    SELECT * INTO v_player
    FROM public.room_players
    WHERE room_id = p_room_id AND user_id = v_user_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Player not found in room';
    END IF;

    IF v_player.is_murdered THEN
        UPDATE public.room_players
        SET date_completed = true
        WHERE id = v_player.id
        RETURNING * INTO v_player;
    ELSIF NOT v_player.date_completed THEN
        IF p_profile_id IS NOT NULL THEN
            SELECT * INTO v_match
            FROM public.player_round_matches
            WHERE room_id = p_room_id
              AND round_number = v_room.current_round
              AND user_id = v_user_id
              AND profile_id = p_profile_id;

            IF NOT FOUND THEN
                RAISE EXCEPTION 'Selected profile was not a match';
            END IF;

            v_outcome := v_match.date_outcome;
            v_points := v_match.date_points;

            INSERT INTO public.player_date_history (
                room_id, round_number, user_id, profile_id, date_outcome, date_points
            ) VALUES (
                p_room_id, v_room.current_round, v_user_id, p_profile_id, v_outcome, v_points
            )
            ON CONFLICT (room_id, user_id, profile_id) DO NOTHING;

            UPDATE public.room_players
            SET selected_date_profile_id = p_profile_id,
                score = score + v_points,
                is_murdered = (v_outcome = 'murdered'),
                date_completed = true
            WHERE id = v_player.id
            RETURNING * INTO v_player;
        ELSE
            UPDATE public.room_players
            SET date_completed = true,
                selected_date_profile_id = NULL
            WHERE id = v_player.id
            RETURNING * INTO v_player;
        END IF;
    END IF;

    SELECT COUNT(*) INTO v_uncompleted_dates
    FROM public.room_players
    WHERE room_id = p_room_id
      AND is_murdered = false
      AND date_completed = false;

    IF v_uncompleted_dates = 0 THEN
        SELECT COUNT(*) INTO v_alive_count
        FROM public.room_players
        WHERE room_id = p_room_id
          AND is_murdered = false;

        IF v_room.current_round >= v_max_rounds OR v_alive_count = 0 THEN
            UPDATE public.rooms
            SET status = 'completed',
                updated_at = now()
            WHERE id = p_room_id
            RETURNING * INTO v_room;

            v_round_advanced := true;
        ELSE
            v_next_round := v_room.current_round + 1;

            UPDATE public.rooms
            SET current_round = v_next_round,
                round_phase = 'swiping',
                updated_at = now()
            WHERE id = p_room_id
            RETURNING * INTO v_room;

            UPDATE public.room_players
            SET likes_count = 0,
                matches_count = 0,
                round_completed = false,
                date_completed = false,
                selected_date_profile_id = NULL
            WHERE room_id = p_room_id;

            PERFORM public.seed_round_data(p_room_id, v_next_round);

            IF NOT EXISTS (
                SELECT 1
                FROM public.game_round_profiles grp
                JOIN public.room_players rp
                  ON rp.room_id = grp.room_id
                 AND rp.user_id = grp.user_id
                WHERE grp.room_id = p_room_id
                  AND grp.round_number = v_next_round
                  AND rp.is_murdered = false
            ) THEN
                UPDATE public.rooms
                SET status = 'completed',
                    updated_at = now()
                WHERE id = p_room_id
                RETURNING * INTO v_room;
            END IF;

            v_round_advanced := true;
        END IF;
    END IF;

    RETURN json_build_object(
        'success', true,
        'date_outcome', v_outcome,
        'date_points', v_points,
        'new_score', v_player.score,
        'is_murdered', v_player.is_murdered,
        'date_completed', v_player.date_completed,
        'round_advanced', v_round_advanced,
        'current_round', v_room.current_round,
        'round_phase', v_room.round_phase,
        'room_status', v_room.status
    );
END;
$$;

-- 2. Host-only end_game RPC: transitions an active game to 'completed' so all players see the Scoring Summary
CREATE OR REPLACE FUNCTION public.end_game(p_room_id UUID)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth, pg_temp
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_room public.rooms%ROWTYPE;
BEGIN
    SELECT * INTO v_room FROM public.rooms WHERE id = p_room_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Room not found';
    END IF;

    IF v_room.host_id != v_user_id THEN
        RAISE EXCEPTION 'Only the host can end the game';
    END IF;

    IF v_room.status = 'in_progress' THEN
        UPDATE public.rooms
        SET status = 'completed',
            updated_at = now()
        WHERE id = p_room_id
        RETURNING * INTO v_room;
    END IF;

    RETURN json_build_object(
        'success', true,
        'room_status', v_room.status,
        'current_round', v_room.current_round
    );
END;
$$;

-- 3. Update fetch_game_round_state to include per-player outcome breakdown and current player's date history
CREATE OR REPLACE FUNCTION public.fetch_game_round_state(p_room_id UUID)
RETURNS json
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth, pg_temp
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_room public.rooms%ROWTYPE;
    v_players json;
    v_profiles json;
    v_my_likes json;
    v_my_matches json;
    v_my_date_history json;
BEGIN
    SELECT * INTO v_room FROM public.rooms WHERE id = p_room_id;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Room not found';
    END IF;

    IF v_user_id IS NULL THEN
        SELECT user_id INTO v_user_id FROM public.room_players WHERE room_id = p_room_id ORDER BY seat_number ASC LIMIT 1;
    END IF;

    SELECT json_agg(
        json_build_object(
            'id', p.id,
            'user_id', p.user_id,
            'display_name', p.display_name,
            'seat_number', p.seat_number,
            'is_host', p.is_host,
            'likes_count', p.likes_count,
            'likes_required', (
                SELECT LEAST(3, COUNT(*)::INT)
                FROM public.game_round_profiles grp
                WHERE grp.room_id = p.room_id
                  AND grp.round_number = v_room.current_round
                  AND grp.user_id = p.user_id
            ),
            'dated_count', (
                SELECT COUNT(*)::INT
                FROM public.player_date_history pdh
                WHERE pdh.room_id = p.room_id
                  AND pdh.user_id = p.user_id
            ),
            'great_count', (
                SELECT COUNT(*)::INT
                FROM public.player_date_history pdh
                WHERE pdh.room_id = p.room_id
                  AND pdh.user_id = p.user_id
                  AND pdh.date_outcome = 'great'
            ),
            'good_count', (
                SELECT COUNT(*)::INT
                FROM public.player_date_history pdh
                WHERE pdh.room_id = p.room_id
                  AND pdh.user_id = p.user_id
                  AND pdh.date_outcome = 'good'
            ),
            'bad_count', (
                SELECT COUNT(*)::INT
                FROM public.player_date_history pdh
                WHERE pdh.room_id = p.room_id
                  AND pdh.user_id = p.user_id
                  AND pdh.date_outcome = 'bad'
            ),
            'murdered_by_name', (
                SELECT cp.name
                FROM public.player_date_history pdh
                JOIN public.catalog_profiles cp ON cp.id = pdh.profile_id
                WHERE pdh.room_id = p.room_id
                  AND pdh.user_id = p.user_id
                  AND pdh.date_outcome = 'murdered'
                ORDER BY pdh.round_number DESC
                LIMIT 1
            ),
            'matches_count', p.matches_count,
            'round_completed', p.round_completed,
            'date_completed', p.date_completed,
            'looking_for', p.looking_for,
            'sex_organs', p.sex_organs,
            'score', p.score,
            'is_murdered', p.is_murdered,
            'selected_date_profile_id', p.selected_date_profile_id
        ) ORDER BY p.seat_number ASC
    ) INTO v_players
    FROM public.room_players p
    WHERE p.room_id = p_room_id;

    SELECT json_agg(
        json_build_object(
            'id', cp.id,
            'slug', cp.slug,
            'name', cp.name,
            'age', cp.age,
            'gender', cp.gender,
            'occupation', cp.occupation,
            'location', cp.location,
            'bio', cp.bio,
            'red_flags', cp.red_flags,
            'green_flags', cp.green_flags,
            'prompt_question', cp.prompt_question,
            'prompt_answer', cp.prompt_answer,
            'avatar_url', cp.avatar_url,
            'extra_photos', COALESCE(cp.extra_photos, '{}'::TEXT[]),
            'avatar_svg', cp.avatar_svg,
            'position', grp.position,
            'is_match', (prm.id IS NOT NULL),
            'date_outcome', prm.date_outcome,
            'date_points', prm.date_points
        ) ORDER BY grp.position ASC
    ) INTO v_profiles
    FROM public.game_round_profiles grp
    JOIN public.catalog_profiles cp ON cp.id = grp.profile_id
    LEFT JOIN public.player_round_matches prm
      ON prm.room_id = grp.room_id
     AND prm.round_number = grp.round_number
     AND prm.user_id = grp.user_id
     AND prm.profile_id = grp.profile_id
    WHERE grp.room_id = p_room_id
      AND grp.round_number = v_room.current_round
      AND grp.user_id = v_user_id;

    SELECT json_agg(
        json_build_object(
            'profile_id', ppl.profile_id,
            'is_match', ppl.is_match,
            'created_at', ppl.created_at
        )
    ) INTO v_my_likes
    FROM public.player_profile_likes ppl
    WHERE ppl.room_id = p_room_id
      AND ppl.round_number = v_room.current_round
      AND ppl.user_id = v_user_id;

    SELECT json_agg(
        json_build_object(
            'profile_id', cp.id,
            'slug', cp.slug,
            'name', cp.name,
            'age', cp.age,
            'gender', cp.gender,
            'occupation', cp.occupation,
            'location', cp.location,
            'bio', cp.bio,
            'red_flags', cp.red_flags,
            'green_flags', cp.green_flags,
            'prompt_question', cp.prompt_question,
            'prompt_answer', cp.prompt_answer,
            'avatar_url', cp.avatar_url,
            'extra_photos', COALESCE(cp.extra_photos, '{}'::TEXT[]),
            'avatar_svg', cp.avatar_svg,
            'date_outcome', prm.date_outcome,
            'date_points', prm.date_points
        )
    ) INTO v_my_matches
    FROM public.player_profile_likes ppl
    JOIN public.player_round_matches prm
      ON prm.room_id = ppl.room_id
     AND prm.round_number = ppl.round_number
     AND prm.user_id = ppl.user_id
     AND prm.profile_id = ppl.profile_id
    JOIN public.catalog_profiles cp ON cp.id = prm.profile_id
    WHERE ppl.room_id = p_room_id
      AND ppl.round_number = v_room.current_round
      AND ppl.user_id = v_user_id
      AND ppl.is_match = true;

    SELECT json_agg(
        json_build_object(
            'round_number', pdh.round_number,
            'profile_name', cp.name,
            'occupation', cp.occupation,
            'avatar_url', cp.avatar_url,
            'date_outcome', pdh.date_outcome,
            'date_points', pdh.date_points
        ) ORDER BY pdh.round_number ASC
    ) INTO v_my_date_history
    FROM public.player_date_history pdh
    JOIN public.catalog_profiles cp ON cp.id = pdh.profile_id
    WHERE pdh.room_id = p_room_id
      AND pdh.user_id = v_user_id;

    RETURN json_build_object(
        'room', row_to_json(v_room),
        'players', COALESCE(v_players, '[]'::json),
        'profiles', COALESCE(v_profiles, '[]'::json),
        'my_likes', COALESCE(v_my_likes, '[]'::json),
        'my_matches', COALESCE(v_my_matches, '[]'::json),
        'my_date_history', COALESCE(v_my_date_history, '[]'::json)
    );
END;
$$;
