-- Migration: 20261205000000_remove_real_person_profiles.sql
-- Remove personas based on real people. Dependent rows (round profiles, likes,
-- dated history) cascade; selected_date_profile_id is set to NULL.

DELETE FROM public.catalog_profiles
WHERE slug IN ('chris-fegela', 'kimber-balsam', 'jacqlyn-fern');
