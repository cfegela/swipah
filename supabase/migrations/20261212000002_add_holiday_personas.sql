-- Migration: 20261212000002_add_holiday_personas.sql
-- Add 8 holiday personas: Cal Chillingsworth and Crystal Drifton (snowpeople), Rusty Redmuzzle and Holly Tinselhoof (claymation-style reindeer),
-- Grover Grimshaw and Gwendolyn Grumpmoor (grumpy green furry mountain folk), Nick Claus and Marybeth Claus (order_idx 208..215).

INSERT INTO public.catalog_profiles (
    slug, name, age, gender, occupation, location, bio, red_flags, green_flags, prompt_question, prompt_answer, avatar_svg, avatar_url, extra_photos, order_idx
) VALUES
(
    'cal-chillingsworth',
    'Cal Chillingsworth',
    40,
    'man',
    'Winter Carnival Rink Attendant',
    'Duluth, MN',
    'Three snowballs tall and proud of every one. I run the ice rink at the Duluth Winter Carnival, wear the same silk hat I''ve owned for decades, and I tell terrible puns about staying cool. Please keep all hair dryers, saunas, and Florida out of the conversation.',
    ARRAY[
        'Cannot be left near a space heater, a sauna, or a sunny window',
        'Tells every cold-weather pun in existence and laughs hardest at his own',
        'Gets sentimental and slightly slushy about the first day of spring'
    ],
    ARRAY[
        'Gentle, goofy, and unflappably cheerful, rain or shine (preferably shine-free)',
        'Will teach you to skate and never let you fall',
        'Makes the best hot cocoa in the Northland and drinks none of it'
    ],
    'You should swipe right if:',
    'You like cold hands, warm hearts, and a man who will never, ever tell you to calm down.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0c4a6e"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#f8fafc"/><circle cx="100" cy="92" r="32" fill="#e2e8f0"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#b91c1c"/></svg>',
    '/profiles/cal-chillingsworth.jpg',
    ARRAY['/profiles/cal-chillingsworth-2.jpg', '/profiles/cal-chillingsworth-3.jpg'],
    208
),
(
    'crystal-drifton',
    'Crystal Drifton',
    38,
    'woman',
    'Ice Sculpture Artist',
    'Burlington, VT',
    'Three perfectly stacked snowballs, one very sharp chisel, and an eye for a clean line. I carve swans, dragons, and the occasional wedding centerpiece, and I''m looking for someone who appreciates fine craftsmanship and doesn''t bring blowtorches to dinner.',
    ARRAY[
        'Visibly panics around open flame, hot tubs, and enthusiastic cooks',
        'Critiques the symmetry of every snowman she passes',
        'Her last three exes are on display in the garden, and she says that is a coincidence'
    ],
    ARRAY[
        'Incredibly steady hands and a ridiculously patient heart',
        'Will carve you a swan for your birthday and a dragon for your anniversary',
        'Cool under pressure, always, and fiercely loyal to the right person'
    ],
    'The way to win me over is:',
    'Respect the craft, dress warmly, and never ever say the words "melt in my arms" on a first date.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#3b0764"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#f1f5f9"/><circle cx="100" cy="92" r="32" fill="#e2e8f0"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#14b8a6"/></svg>',
    '/profiles/crystal-drifton.jpg',
    ARRAY['/profiles/crystal-drifton-2.jpg', '/profiles/crystal-drifton-3.jpg'],
    209
),
(
    'rusty-redmuzzle',
    'Rusty Redmuzzle',
    35,
    'man',
    'Night-Shift Sleigh Navigator',
    'Fairbanks, AK',
    'Stop-motion handsome, with a glowing red nose that lights up every foggy night shift. I spent years being told it was a flaw, and now it guides a very important sleigh through storms. Looking for someone who sees the glow in the dark.',
    ARRAY[
        'His nose lights up when he gets excited, nervous, or embarrassed, and he cannot turn it off',
        'Will tear up at the words "Reindeer Games" and then change the subject',
        'Insanely competitive about sleigh racing and bad at hiding it'
    ],
    ARRAY[
        'Guides you home safely through any storm',
        'Remembers every kind word anyone ever said to him',
        'Generous, sweet, and absolutely thrilled to get a second chance at anything'
    ],
    'My ideal Sunday looks like:',
    'Cocoa on a hilltop under the aurora, a long flight above the clouds, and a quiet barn with someone warm beside me.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#7f1d1d"/><circle cx="100" cy="102" r="9" fill="#ef4444"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#a16207"/><circle cx="100" cy="92" r="32" fill="#ca8a04"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/rusty-redmuzzle.jpg',
    ARRAY['/profiles/rusty-redmuzzle-2.jpg', '/profiles/rusty-redmuzzle-3.jpg'],
    210
),
(
    'holly-tinselhoof',
    'Holly Tinselhoof',
    33,
    'woman',
    'Flight Academy Instructor',
    'Anchorage, AK',
    'Stop-motion sweet with a pink bow and a serious flying license. I teach the next class of sleigh pilots how to take off, land, and handle a hailstorm. I love ice skating, hot cocoa, and anyone who can keep up with me at altitude.',
    ARRAY[
        'Brings up her flight record on the first date',
        'Will tell you the name of every reindeer she has ever dated, in order',
        'Gets a competitive gleam over any game involving hoops or finish lines'
    ],
    ARRAY[
        'Encouraging, patient, and a natural-born teacher',
        'Will fly you anywhere and never make you feel small for being nervous',
        'Her laugh is a bell, and she does not hold back'
    ],
    'You should swipe right if:',
    'You want a sweet girl with a hidden wild side, a warm cabin, and a very, very fast sleigh.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#831843"/><path d="M82 40 L100 24 L118 40 Z" fill="#f9a8d4"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#d4a373"/><circle cx="100" cy="92" r="32" fill="#e9c9a0"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#0d9488"/></svg>',
    '/profiles/holly-tinselhoof.jpg',
    ARRAY['/profiles/holly-tinselhoof-2.jpg', '/profiles/holly-tinselhoof-3.jpg'],
    211
),
(
    'grover-grimshaw',
    'Grover Grimshaw',
    49,
    'man',
    'Municipal Noise Ordinance Officer',
    'Leadville, CO',
    'Green, grumpy, and exactly where I want to be: halfway up a mountain with a cup of black coffee and a very loud sign that says QUIET. I enforce noise ordinances by day and I''m secretly a sucker for a good pie. Do not ask me about carols.',
    ARRAY[
        'Will tear down your inflatable lawn decorations without a moment of hesitation',
        'Has a detailed spreadsheet of every neighbor who is too loud',
        'Cannot hear "Merry" without his eye twitching'
    ],
    ARRAY[
        'A big, secretly soft heart that grows when you least expect it',
        'Cooks one hell of a roast and never forgets an anniversary',
        'Fiercely protective of the people who earn his trust'
    ],
    'The way to win me over is:',
    'Show up with a pie, keep your voice down, and let me pretend I am not enjoying myself.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14532d"/><path d="M80 72 L96 64 M120 72 L104 64" stroke="#1f2937" stroke-width="4"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#65a30d"/><circle cx="100" cy="92" r="32" fill="#84cc16"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#7f1d1d"/></svg>',
    '/profiles/grover-grimshaw.jpg',
    ARRAY['/profiles/grover-grimshaw-2.jpg', '/profiles/grover-grimshaw-3.jpg'],
    212
),
(
    'gwendolyn-grumpmoor',
    'Gwendolyn Grumpmoor',
    45,
    'woman',
    'Pawn Shop Owner',
    'Bend, OR',
    'Green fur, quick wit, and a keen eye for what something is really worth. I run the sharpest pawn shop in Bend, haggle like it''s an Olympic sport, and I''ll tell you flat out whether your watch is real. Bring snacks and a sense of humor.',
    ARRAY[
        'Will appraise your watch, your ring, and your entire personality within ninety seconds',
        'Considers inflatable lawn decorations a personal attack',
        'Has never lost a haggling contest and will not start now'
    ],
    ARRAY[
        'Sharp as a tack, funny as hell, and loyal to the bone',
        'Will find you the perfect gift for under forty dollars',
        'Quietly the softest person you will ever meet, if she decides she likes you'
    ],
    'My ideal Sunday looks like:',
    'A snowy hike, a thermos of something spiked, and absolutely no small talk.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#365314"/><path d="M84 34 Q100 18 116 34" stroke="#65a30d" stroke-width="8" fill="none"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#84cc16"/><circle cx="100" cy="92" r="32" fill="#a3e635"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#475569"/></svg>',
    '/profiles/gwendolyn-grumpmoor.jpg',
    ARRAY['/profiles/gwendolyn-grumpmoor-2.jpg', '/profiles/gwendolyn-grumpmoor-3.jpg'],
    213
),
(
    'nick-claus',
    'Nick Claus',
    58,
    'man',
    'Toy Workshop Owner',
    'North Pole, AK',
    'Jolly, round, and bearded by profession. I run a family toy workshop up north, keep very detailed lists, and I am famously good with chimneys. Looking for a partner who enjoys long winters, good cocoa, and a man who always shows up on time on December 24th.',
    ARRAY[
        'Keeps a ledger of everything you have done and will quote it back to you',
        'Cannot resist a plate of cookies and has no idea what the word "diet" means',
        'Only available on one night a year, but makes the other 364 count'
    ],
    ARRAY[
        'Gives the warmest hugs in the Northern Hemisphere',
        'Generous to a fault and never forgets a birthday',
        'Surprisingly romantic with a fireplace, a sleigh, and a thousand years of practice'
    ],
    'What I am drawn to:',
    'Kindness, a mischievous streak, and someone who will leave out milk and cookies just for me.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#991b1b"/><path d="M60 70 Q100 20 140 70 L140 60 Q100 10 60 60 Z" fill="#dc2626"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#f8fafc"/><circle cx="100" cy="92" r="32" fill="#fecaca"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/nick-claus.jpg',
    ARRAY['/profiles/nick-claus-2.jpg', '/profiles/nick-claus-3.jpg'],
    214
),
(
    'marybeth-claus',
    'Marybeth Claus',
    55,
    'woman',
    'Head Baker',
    'North Pole, AK',
    'I run the busiest bakery north of the Arctic Circle, and I feed an army of elves three times a day. Warm, practical, and not as innocent as the apron suggests. If you like flour on the countertop and a woman who knows exactly what she wants, say hello.',
    ARRAY[
        'Will absolutely judge you if you refuse a cookie',
        'Has a very long list of rules about her kitchen, and has never been seen breaking one',
        'Not as sweet as her pies, and she wants you to know that'
    ],
    ARRAY[
        'Makes the best gingerbread in the world and shares the recipe with no one',
        'Kind, funny, and endlessly warm, with a wicked streak',
        'Takes care of everyone around her and still has energy for a late-night kiss'
    ],
    'You should swipe right if:',
    'You want a woman who bakes at 4 AM, laughs at everything, and can handle a long winter.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#9f1239"/><path d="M52 96 Q56 34 100 30 Q144 34 148 96 Q150 140 100 148 Q50 140 52 96 Z" fill="#e2e8f0"/><circle cx="100" cy="92" r="32" fill="#fde68a"/><circle cx="88" cy="88" r="4" fill="#1f2937"/><circle cx="112" cy="88" r="4" fill="#1f2937"/><path d="M48 174 Q100 132 152 174 Z" fill="#16a34a"/></svg>',
    '/profiles/marybeth-claus.jpg',
    ARRAY['/profiles/marybeth-claus-2.jpg', '/profiles/marybeth-claus-3.jpg'],
    215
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
