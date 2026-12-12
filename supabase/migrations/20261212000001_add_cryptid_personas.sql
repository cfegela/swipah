-- Migration: 20261212000001_add_cryptid_personas.sql
-- Add 2 cryptid personas: Yvonne Hoarfrost (yeti, woman) and Gus Bramblewood (sasquatch, man) (order_idx 206..207).

INSERT INTO public.catalog_profiles (
    slug, name, age, gender, occupation, location, bio, red_flags, green_flags, prompt_question, prompt_answer, avatar_svg, avatar_url, extra_photos, order_idx
) VALUES
(
    'yvonne-hoarfrost',
    'Yvonne Hoarfrost',
    41,
    'woman',
    'Avalanche Forecaster',
    'Jackson Hole, WY',
    'Yes, I''m a yeti. No, I won''t pose for your cousin''s podcast. I read snowpack for the Teton backcountry all winter, and I''d rather spend a blizzard under a pile of quilts with someone warm than on any ski-resort sundeck.',
    ARRAY[
        'Corrects anyone who calls her a Bigfoot, a sasquatch, or "abominable" within four seconds',
        'Sheds like crazy every spring and refuses to apologize for it',
        'Keeps her cabin thermostat at 52 degrees and that is final'
    ],
    ARRAY[
        'Warmest hugs in Wyoming, with forty pounds of snuggle to spare',
        'Will dig your car out of any snowbank and refuse your thank-you beer',
        'Fiercely loyal, fluent in bad puns, and shockingly good at slow dancing'
    ],
    'You should swipe right if:',
    'You can handle a long winter, a longer cuddle, and a woman who will absolutely win the snowball fight.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0c4a6e"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#e5e7eb"/><circle cx="100" cy="92" r="32" fill="#f3f4f6"/><circle cx="88" cy="88" r="4" fill="#b45309"/><circle cx="112" cy="88" r="4" fill="#b45309"/><ellipse cx="100" cy="102" rx="6" ry="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#14b8a6"/></svg>',
    '/profiles/yvonne-hoarfrost.jpg',
    ARRAY['/profiles/yvonne-hoarfrost-2.jpg', '/profiles/yvonne-hoarfrost-3.jpg'],
    206
),
(
    'gus-bramblewood',
    'Gus Bramblewood',
    47,
    'man',
    'Timber-Frame Cabin Builder',
    'Willow Creek, CA',
    'Hand-hewn redwood cabins, cast-iron skillet trout, and a firm policy against selfies. Yes, I''m a sasquatch, and no, those footprints in your backyard were not me. Eight feet of gentle, flannel-wearing lumberjack looking for quiet mornings and loud thunderstorms.',
    ARRAY[
        'Gets visibly shy when anyone points a camera at him',
        'Smells faintly of campfire, wet moss, and a very committed woodland animal',
        'Will not leave the forest for anything south of Eureka'
    ],
    ARRAY[
        'Can carry you, a loaded cooler, and a canoe in a single trip',
        'Builds furniture with his own hands and writes the sweetest notes',
        'Never misses a sunrise and always makes the coffee'
    ],
    'The way to win me over is:',
    'Bring a thermos, take your boots off by the creek, and don''t ask me to do the roar. Okay, maybe once.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14532d"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#7c4a2a"/><circle cx="100" cy="92" r="32" fill="#a16f4a"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><ellipse cx="100" cy="102" rx="7" ry="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#b91c1c"/></svg>',
    '/profiles/gus-bramblewood.jpg',
    ARRAY['/profiles/gus-bramblewood-2.jpg', '/profiles/gus-bramblewood-3.jpg'],
    207
)
ON CONFLICT (slug) DO UPDATE SET
    name = EXCLUDED.name,
    age = EXCLUDED.age,
    gender = EXCLUDED.gender,
    occupation = EXCLUDED.occupation,
    location = EXCLUDED.location,
    bio = EXCLUDED.bio,
    red_flags = EXCLUDED.red_flags,
    green_flags = EXCLUDED.green_flags,
    prompt_question = EXCLUDED.prompt_question,
    prompt_answer = EXCLUDED.prompt_answer,
    avatar_svg = EXCLUDED.avatar_svg,
    avatar_url = EXCLUDED.avatar_url,
    extra_photos = EXCLUDED.extra_photos,
    order_idx = EXCLUDED.order_idx;
