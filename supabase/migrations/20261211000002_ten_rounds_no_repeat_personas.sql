-- Migration: 20261211000002_ten_rounds_no_repeat_personas.sql
-- Cap games at 10 rounds and strictly prevent showing any persona twice to the same player in a room.

-- 1. Update seed_round_data to strictly exclude any profile previously shown to the player in this room
CREATE OR REPLACE FUNCTION public.seed_round_data(p_room_id UUID, p_round_number INT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth, pg_temp
AS $$
DECLARE
    v_player_rec RECORD;
    v_match_rec RECORD;
    v_rand FLOAT;
    v_outcome TEXT;
    v_points INT;
    v_outcomes TEXT[];
    v_match_idx INT;
    v_seeded_count INT;
    v_picked_ids UUID[];
    v_remaining_needed INT;
BEGIN
    FOR v_player_rec IN (
        SELECT user_id, looking_for
        FROM public.room_players
        WHERE room_id = p_room_id AND is_murdered = false
    ) LOOP
        IF EXISTS (
            SELECT 1 FROM public.game_round_profiles
            WHERE room_id = p_room_id
              AND round_number = p_round_number
              AND user_id = v_player_rec.user_id
        ) THEN
            CONTINUE;
        END IF;

        v_picked_ids := '{}';

        IF v_player_rec.looking_for IN ('Man', 'Woman') THEN
            -- Pick up to 10 never-before-seen profiles of the chosen gender
            SELECT COALESCE(array_agg(picked.id), '{}')
            INTO v_picked_ids
            FROM (
                SELECT cp.id
                FROM public.catalog_profiles cp
                WHERE cp.gender = lower(v_player_rec.looking_for)
                  AND NOT EXISTS (
                      SELECT 1
                      FROM public.game_round_profiles grp
                      WHERE grp.room_id = p_room_id
                        AND grp.user_id = v_player_rec.user_id
                        AND grp.profile_id = cp.id
                  )
                  AND NOT EXISTS (
                      SELECT 1
                      FROM public.player_date_history pdh
                      WHERE pdh.room_id = p_room_id
                        AND pdh.user_id = v_player_rec.user_id
                        AND pdh.profile_id = cp.id
                  )
                ORDER BY random()
                LIMIT 10
            ) AS picked;
        ELSE
            -- 'Both': target 5 unseen men + 5 unseen women, topping up from the other gender if one runs short
            SELECT COALESCE(array_agg(picked.id), '{}')
            INTO v_picked_ids
            FROM (
                (
                    SELECT cp.id
                    FROM public.catalog_profiles cp
                    WHERE cp.gender = 'man'
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.game_round_profiles grp
                          WHERE grp.room_id = p_room_id
                            AND grp.user_id = v_player_rec.user_id
                            AND grp.profile_id = cp.id
                      )
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.player_date_history pdh
                          WHERE pdh.room_id = p_room_id
                            AND pdh.user_id = v_player_rec.user_id
                            AND pdh.profile_id = cp.id
                      )
                    ORDER BY random()
                    LIMIT 5
                )
                UNION ALL
                (
                    SELECT cp.id
                    FROM public.catalog_profiles cp
                    WHERE cp.gender = 'woman'
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.game_round_profiles grp
                          WHERE grp.room_id = p_room_id
                            AND grp.user_id = v_player_rec.user_id
                            AND grp.profile_id = cp.id
                      )
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.player_date_history pdh
                          WHERE pdh.room_id = p_room_id
                            AND pdh.user_id = v_player_rec.user_id
                            AND pdh.profile_id = cp.id
                      )
                    ORDER BY random()
                    LIMIT 5
                )
            ) AS picked;

            v_remaining_needed := 10 - COALESCE(array_length(v_picked_ids, 1), 0);
            IF v_remaining_needed > 0 THEN
                SELECT v_picked_ids || COALESCE(array_agg(extra.id), '{}')
                INTO v_picked_ids
                FROM (
                    SELECT cp.id
                    FROM public.catalog_profiles cp
                    WHERE NOT (cp.id = ANY(v_picked_ids))
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.game_round_profiles grp
                          WHERE grp.room_id = p_room_id
                            AND grp.user_id = v_player_rec.user_id
                            AND grp.profile_id = cp.id
                      )
                      AND NOT EXISTS (
                          SELECT 1
                          FROM public.player_date_history pdh
                          WHERE pdh.room_id = p_room_id
                            AND pdh.user_id = v_player_rec.user_id
                            AND pdh.profile_id = cp.id
                      )
                    ORDER BY random()
                    LIMIT v_remaining_needed
                ) AS extra;
            END IF;
        END IF;

        v_seeded_count := COALESCE(array_length(v_picked_ids, 1), 0);

        IF v_seeded_count = 0 THEN
            -- Player has seen every eligible profile in this room; do not stall other players
            UPDATE public.room_players
            SET round_completed = true,
                date_completed = true
            WHERE room_id = p_room_id
              AND user_id = v_player_rec.user_id;
            CONTINUE;
        END IF;

        -- Insert picked profiles in a freshly shuffled order
        INSERT INTO public.game_round_profiles (room_id, round_number, user_id, profile_id, position)
        SELECT
            p_room_id,
            p_round_number,
            v_player_rec.user_id,
            shuffled.id,
            row_number() OVER ()
        FROM (
            SELECT elem AS id
            FROM unnest(v_picked_ids) AS elem
            ORDER BY random()
        ) AS shuffled;

        -- Pick up to 3 distinct outcomes (matching <= 3 profiles in deck)
        v_rand := random();
        IF v_rand < 0.70 THEN
            v_outcomes := ARRAY['great', 'good', 'bad'];
        ELSIF v_rand < 0.80 THEN
            v_outcomes := ARRAY['good', 'bad', 'murdered'];
        ELSIF v_rand < 0.90 THEN
            v_outcomes := ARRAY['great', 'bad', 'murdered'];
        ELSE
            v_outcomes := ARRAY['great', 'good', 'murdered'];
        END IF;

        SELECT array_agg(elem ORDER BY random()) INTO v_outcomes
        FROM unnest(v_outcomes) AS elem;

        v_match_idx := 1;
        FOR v_match_rec IN (
            SELECT grp.profile_id
            FROM public.game_round_profiles grp
            WHERE grp.room_id = p_room_id
              AND grp.round_number = p_round_number
              AND grp.user_id = v_player_rec.user_id
            ORDER BY random()
            LIMIT 3
        ) LOOP
            v_outcome := v_outcomes[v_match_idx];
            IF v_outcome = 'great' THEN
                v_points := 1000;
            ELSIF v_outcome = 'good' THEN
                v_points := 500;
            ELSIF v_outcome = 'bad' THEN
                v_points := -500;
            ELSE
                v_points := 0;
            END IF;

            INSERT INTO public.player_round_matches (
                room_id, round_number, user_id, profile_id, date_outcome, date_points
            ) VALUES (
                p_room_id, p_round_number, v_player_rec.user_id, v_match_rec.profile_id, v_outcome, v_points
            )
            ON CONFLICT (room_id, round_number, user_id, profile_id) DO NOTHING;

            v_match_idx := v_match_idx + 1;
        END LOOP;
    END LOOP;
END;
$$;

-- 2. Update complete_player_date to end the game cleanly after Round 10 (or if all players are murdered)
CREATE OR REPLACE FUNCTION public.complete_player_date(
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

            -- Persist date history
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

        -- End game cleanly after Round 10 or if all players have been murdered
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

            -- Safety fallback: end game cleanly if all living players have exhausted every unseen profile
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
