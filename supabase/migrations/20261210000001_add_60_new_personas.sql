-- Migration: 20261210000001_add_60_new_personas.sql
-- Add 60 new personas (30 women, 30 men; ages 24-35; order_idx 86..145).

INSERT INTO public.catalog_profiles (
    slug, name, age, gender, occupation, location, bio, red_flags, green_flags, prompt_question, prompt_answer, avatar_svg, avatar_url, extra_photos, order_idx
) VALUES
(
    'hannah-kessler',
    'Hannah Kessler',
    28,
    'woman',
    'Marine Biologist',
    'Monterey, CA',
    'Tagging leopard sharks in Monterey Bay by morning and drinking crisp albariño on Cannery Row by dusk. Sun-freckled, salt-tangled, and way more fun out of a wetsuit than in one.',
    ARRAY[
        'Will pause a beach makeout to identify an intertidal nudibranch',
        'Her trunk permanently smells faintly of neoprene and kelp',
        'Judges seafood menus by sustainability ratings before ordering'
    ],
    ARRAY[
        'Strong swimmer who looks effortless in nothing but a hoodie or a bikini',
        'Always knows the quietest cove for sunset wine',
        'Warm, tactile, and surprisingly bold once the wetsuit comes off'
    ],
    'You should swipe right if:',
    'You don''t mind sandy car seats and you''re down for midnight tide-pooling.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/hannah-kessler.jpg',
    ARRAY['/profiles/hannah-kessler-2.jpg', '/profiles/hannah-kessler-3.jpg'],
    86
),
(
    'marisol-fuentes',
    'Marisol Fuentes',
    27,
    'woman',
    'Tattoo Artist',
    'Austin, TX',
    'Fine-line botanicals and bold traditional pieces in East Austin all week, Barton Springs cold plunges and mezcal palomas all weekend. Steady hands, sharp wit, and zero interest in boring small talk.',
    ARRAY[
        'Mentally redesigns your bad college tattoo during dinner',
        'Sleeps until noon on Mondays and refuses to apologize',
        'Will dare you to let her pick your next piece on the third date'
    ],
    ARRAY[
        'Deeply patient, attentive, and obsessed with tiny details',
        'Makes the best late-night chilaquiles in Travis County',
        'Unapologetically flirty with killer eye contact'
    ],
    'My most controversial opinion:',
    'Matching couple tattoos are cursed, but matching brunch orders are soulmate behavior.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/marisol-fuentes.jpg',
    ARRAY['/profiles/marisol-fuentes-2.jpg', '/profiles/marisol-fuentes-3.jpg'],
    87
),
(
    'heidi-lindholm',
    'Heidi Lindholm',
    31,
    'woman',
    'Glassblower',
    'Seattle, WA',
    'Shaping 2,000-degree molten glass in Ballard by day, soaking in cedar hot tubs and drinking dark Belgian ales by night. Big laugh, soft curves, and comfortable with intense heat.',
    ARRAY[
        'Has a suspiciously high pain tolerance for hot pans and hot takes',
        'Her apartment has more hand-blown vases than matching plates',
        'Will drag you to a 10 PM ferry ride just to watch the city lights'
    ],
    ARRAY[
        'Radiates effortless confidence in her own skin',
        'Gives the warmest, lingering bear hugs in the Pacific Northwest',
        'Turns ordinary Tuesday dinners into candlelit events'
    ],
    'The quickest way to my heart:',
    'Bring fresh oysters, a dry cider, and a willingness to stay up way too late.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/heidi-lindholm.jpg',
    ARRAY['/profiles/heidi-lindholm-2.jpg', '/profiles/heidi-lindholm-3.jpg'],
    88
),
(
    'priya-nair',
    'Priya Nair',
    26,
    'woman',
    'Bridal Makeup Artist',
    'Scottsdale, AZ',
    'Keeping nervous brides glowing at 5 AM and unwinding poolside with spicy mango margaritas by 5 PM. I know every good lighting angle in Arizona and I pack a mean weekend bag.',
    ARRAY[
        'Takes 45 minutes to get ready even for a casual taco run',
        'Subtly judges bad overhead restaurant lighting',
        'Her bathroom counter has zero spare square inches'
    ],
    ARRAY[
        'Always smells faintly of jasmine and warm vanilla',
        'Calm, funny, and the ultimate hype-woman in any room',
        'Loves desert sunsets, hotel robes, and slow Sunday mornings'
    ],
    'I''m looking for:',
    'Someone who can handle spicy food, spontaneous road trips to Sedona, and stealing my hotel slippers.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/priya-nair.jpg',
    ARRAY['/profiles/priya-nair-2.jpg', '/profiles/priya-nair-3.jpg'],
    89
),
(
    'kylie-brennan',
    'Kylie Brennan',
    24,
    'woman',
    'Surf Instructor',
    'Encinitas, CA',
    'Dawn patrol at Swamis, acai bowls on Highway 101, and teaching tourists how not to pearl a nine-foot longboard. Perpetually tan, barefoot whenever legal, and way too competitive at beach volleyball.',
    ARRAY[
        'Checks Surfline before checking her text messages',
        'Owns fourteen bikinis and exactly one pair of dress shoes',
        'Will wake you up at 6 AM for glassy offshore waves'
    ],
    ARRAY[
        'Infectious golden-retriever energy with a wicked teasing streak',
        'Toned, sun-warmed, and always down for a late-night burrito run',
        'Zero drama, maximum laughs'
    ],
    'First date idea:',
    'Sunset surf session followed by fish tacos and seeing who loses at pool.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/kylie-brennan.jpg',
    ARRAY['/profiles/kylie-brennan-2.jpg', '/profiles/kylie-brennan-3.jpg'],
    90
),
(
    'chiara-ferretti',
    'Chiara Ferretti',
    29,
    'woman',
    'Artisan Gelato Maker',
    'Charleston, SC',
    'Churning roasted pistachio and roasted-fig gelato in historic Charleston using my Nonna''s copper kettles. Lush curves, espresso-fueled charm, and strong opinions about real vanilla beans.',
    ARRAY[
        'Will silently judge you if you order plain chocolate over stracciatella',
        'Talks with her hands even when holding an Aperol spritz',
        'Insists on late-night kitchen taste tests at 11 PM'
    ],
    ARRAY[
        'Brings pints of off-menu seasonal gelato to your apartment',
        'Warm, sensual, and unapologetically loves good food and good company',
        'Makes every evening feel like an Italian summer holiday'
    ],
    'The key to winning me over:',
    'Appreciate real butter, real curves, and slow walks through Charleston after dark.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/chiara-ferretti.jpg',
    ARRAY['/profiles/chiara-ferretti-2.jpg', '/profiles/chiara-ferretti-3.jpg'],
    91
),
(
    'naomi-okafor',
    'Naomi Okafor',
    32,
    'woman',
    'Orchestra & Session Cellist',
    'Boston, MA',
    'Playing Brahms with the chamber ensemble on Friday and laying down lush string tracks for indie soul albums on Saturday. Quietly devastating dry humor, great posture, and a weak spot for natural red wine.',
    ARRAY[
        'Her cello gets the front passenger seat—you''re riding in the back',
        'Has calluses on her left fingertips and zero patience for off-key karaoke',
        'Falls asleep during action movies in under twelve minutes'
    ],
    ARRAY[
        'Velvet voice, graceful presence, and deeply sensual energy',
        'Curates playlists that will ruin all other playlists for you',
        'Loves late-night vinyl sessions and slow-cooked Sunday dinners'
    ],
    'We''ll get along if:',
    'You appreciate live music, sharp banter, and comfortable silences.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/naomi-okafor.jpg',
    ARRAY['/profiles/naomi-okafor-2.jpg', '/profiles/naomi-okafor-3.jpg'],
    92
),
(
    'audrey-mccall',
    'Audrey McCall',
    30,
    'woman',
    'Ceramicist & Potter',
    'Portland, OR',
    'Throwing stoneware mugs and sculptural vases in a converted warehouse in Southeast Portland. Permanently dusted in white porcelain slip, fueled by oat cortados, and obsessed with rainy-day cabin weekends.',
    ARRAY[
        'Flips restaurant plates upside down to inspect the potter''s mark',
        'Every jacket pocket has at least one dried lump of clay in it',
        'Will talk you into adopting a three-legged rescue hound'
    ],
    ARRAY[
        'Custom-makes your morning coffee mug to fit your exact hand',
        'Cozy, tactile, and deeply affectionate behind closed doors',
        'Zero pretension and the best rainy-night soup recipes'
    ],
    'My ideal Sunday:',
    'Farmers market pastries, wet forest trail, woodstove fire, and nowhere to be.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/audrey-mccall.jpg',
    ARRAY['/profiles/audrey-mccall-2.jpg', '/profiles/audrey-mccall-3.jpg'],
    93
),
(
    'sadie-crawford',
    'Sadie Crawford',
    27,
    'woman',
    'Wildlife Zookeeper',
    'San Diego, CA',
    'Big cat and primate keeper who spends mornings prepping enrichment puzzles for snow leopards and evenings grabbing street tacos in North Park. Strong, fearless, and totally unbothered by getting dirty.',
    ARRAY[
        'Has way too many opinions about zoo enclosure design on vacation',
        'Casual dinner stories occasionally involve sedating a 400-pound tiger',
        'Falls asleep by 10 PM on work nights because 5:30 AM arrives fast'
    ],
    ARRAY[
        'Fearless, grounded, and endlessly funny with wild stories',
        'Fit, outdoorsy, and looks killer in sundresses and swimwear alike',
        'Loyal to the core and loves spontaneous weekend camping trips'
    ],
    'Two truths and a lie:',
    'I''ve bottle-fed a baby cheetah, I broke my collarbone skateboarding, and I hate dogs.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/sadie-crawford.jpg',
    ARRAY['/profiles/sadie-crawford-2.jpg', '/profiles/sadie-crawford-3.jpg'],
    94
),
(
    'freya-sorensen',
    'Freya Sorensen',
    25,
    'woman',
    'Aerial Silks Performer',
    'Las Vegas, NV',
    'Spinning thirty feet above the stage on crimson silks five nights a week and hiking Red Rock Canyon on my days off. Ridiculous flexibility, zero fear of heights, and a soft spot for late-night ramen.',
    ARRAY[
        'Casually stretches into a full split while watching Netflix',
        'Her sleep schedule is completely nocturnal until Tuesday',
        'Has bruised ankles and grips your hand way too hard when excited'
    ],
    ARRAY[
        'Jaw-dropping poise, strength, and playful flirty energy',
        'Knows every hidden off-Strip cocktail bar and late-night diner',
        'Adventurous, confident, and unforgettable in close quarters'
    ],
    'Don''t hate me if I:',
    'Order spicy tonkotsu ramen at 2 AM and insist we split the gyoza.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/freya-sorensen.jpg',
    ARRAY['/profiles/freya-sorensen-2.jpg', '/profiles/freya-sorensen-3.jpg'],
    95
),
(
    'lauren-fitzgerald',
    'Lauren Fitzgerald',
    33,
    'woman',
    'Wedding Florist',
    'Savannah, GA',
    'Building lush hanging floral installations under Spanish moss all weekend and recovering on my porch swing with sweet tea and bourbon every Monday. Southern charm with a surprisingly wicked streak.',
    ARRAY[
        'Sneaks snips of wild jasmine from strangers'' hedges on evening walks',
        'Her refrigerator is 60% chilled peonies and 40% white wine',
        'Gets emotionally attached to good linen napkins'
    ],
    ARRAY[
        'Your place will always have fresh flowers without you asking',
        'Warm, gracious, and loves slow romantic dinners that turn wild',
        'Turns Sunday porch hangs into your favorite part of the week'
    ],
    'You should swipe right if:',
    'You know how to pour a proper bourbon and you look good in a linen shirt.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/lauren-fitzgerald.jpg',
    ARRAY['/profiles/lauren-fitzgerald-2.jpg', '/profiles/lauren-fitzgerald-3.jpg'],
    96
),
(
    'yasmin-haddad',
    'Yasmin Haddad',
    29,
    'woman',
    'Podcast Producer',
    'Brooklyn, NY',
    'Producing narrative culture and true-crime podcasts in Fort Greene and debating over mezze plates until 1 AM. Sharp listener, lush curves, and guaranteed to remember the weird story you told on date one.',
    ARRAY[
        'Asks follow-up questions like she''s interviewing you for an episode',
        'Has 47 unfinished voice memos on her phone',
        'Will ruthlessly critique bad restaurant acoustics'
    ],
    ARRAY[
        'Genuinely curious, hilarious, and an electric conversationalist',
        'Confident, curvy, and magnetic in every room she walks into',
        'Makes killer cardamom coffee and midnight labneh toast'
    ],
    'The best way to ask me out:',
    'Pick a dimly lit Brooklyn wine bar with good playlists and let''s trade our best bad-date stories.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/yasmin-haddad.jpg',
    ARRAY['/profiles/yasmin-haddad-2.jpg', '/profiles/yasmin-haddad-3.jpg'],
    97
),
(
    'brooke-halstead',
    'Brooke Halstead',
    26,
    'woman',
    'Alpine Ski Instructor',
    'Bozeman, MT',
    'Carving Bridger Bowl powder all winter and paddleboarding alpine lakes all summer. Rosy cheeks, strong legs, and undefeated at après-ski shotski races.',
    ARRAY[
        'Owns more ski socks than normal socks',
        'Calls anything under a 10-mile hike ''a quick leg stretcher''',
        'Will steal your flannel before you even finish taking it off'
    ],
    ARRAY[
        'Endless mountain-town warmth and fearless playful energy',
        'Athletic, rosy-cheeked, and loves steaming outdoor hot tubs',
        'Always brings local craft beer and a killer campfire playlist'
    ],
    'Best winter date:',
    'First chair, hot toddies by the lodge fire, and a snow-dusted hot tub after dark.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/brooke-halstead.jpg',
    ARRAY['/profiles/brooke-halstead-2.jpg', '/profiles/brooke-halstead-3.jpg'],
    98
),
(
    'camille-dubois',
    'Camille Dubois',
    34,
    'woman',
    'Boutique Hotel Concierge',
    'New Orleans, LA',
    'Getting last-minute tables at impossible French Quarter restaurants by day and slipping into hidden courtyard bars by night. Impeccable taste, mischievous velvet voice, and a weakness for French 75s.',
    ARRAY[
        'Judges a hotel within ten seconds of smelling the lobby',
        'Knows every bartender in the Marigny by first name',
        'Will gently bully you into ordering the duck confit'
    ],
    ARRAY[
        'Effortlessly turns a casual Tuesday into a five-star night',
        'Poised, sultry, and wickedly funny after two cocktails',
        'Loves late-night brass bands and slow morning beignets'
    ],
    'My love language is:',
    'Insider reservations, whispered jokes across a crowded bar, and staying out past midnight.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/camille-dubois.jpg',
    ARRAY['/profiles/camille-dubois-2.jpg', '/profiles/camille-dubois-3.jpg'],
    99
),
(
    'megan-osullivan',
    'Megan O''Sullivan',
    31,
    'woman',
    'Artisan Cheesemonger',
    'Burlington, VT',
    'Curating cave-aged Vermont cheddars and funky washed-rind wheels by Lake Champlain. Big Irish-American laugh, plush curves, and deeply passionate about crusty sourdough and dry hard cider.',
    ARRAY[
        'Will spend twenty minutes explaining the difference between raw and pasteurized milk',
        'Her idea of a light snack is a three-pound charcuterie board',
        'Never passes a farmstand without pulling over'
    ],
    ARRAY[
        'Shows up to every picnic with life-changing cheese and honeycomb',
        'Warm, radiant, and full of unforced confidence',
        'Gives legendary backrubs and loves cozy lakeside weekends'
    ],
    'The way to win me over:',
    'Bring a crisp bottle of dry Riesling and don''t be afraid of stinky cheese.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/megan-osullivan.jpg',
    ARRAY['/profiles/megan-osullivan-2.jpg', '/profiles/megan-osullivan-3.jpg'],
    100
),
(
    'nora-caldwell',
    'Nora Caldwell',
    35,
    'woman',
    'Indie Bookstore Owner',
    'Asheville, NC',
    'Running a creaky-floored independent bookshop in downtown Asheville with a sleepy tabby cat named Faulkner. Dry wit, sharp eye for good whiskey, and surprisingly naughty once the shop sign flips to Closed.',
    ARRAY[
        'Silently scans your bookshelf within thirty seconds of entering your place',
        'Buys three new paperbacks every time she says she''s decluttering',
        'Gets fiercely competitive at pub trivia'
    ],
    ARRAY[
        'Always recommends the exact book you didn''t know you needed',
        'Calm, witty, and wonderfully affectionate in person',
        'Loves Blue Ridge overlooks, vinyl records, and slow rainy mornings'
    ],
    'Tell me about:',
    'The last book that actually kept you up past 2 AM, or your favorite dive bar jukebox song.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/nora-caldwell.jpg',
    ARRAY['/profiles/nora-caldwell-2.jpg', '/profiles/nora-caldwell-3.jpg'],
    101
),
(
    'jada-alston',
    'Jada Alston',
    28,
    'woman',
    'Film Stunt Performer',
    'Atlanta, GA',
    'Jumping off rooftops, drifting stunt cars, and throwing movie punches in Atlanta by week—lounging poolside with chilled rosé by Sunday. Fearless energy, sculpted curves, and a killer laugh.',
    ARRAY[
        'Points out wire-rigging mistakes in the middle of action movies',
        'Casually mentions breaking two ribs like it''s a fun anecdote',
        'Drives a manual sports coupe a little too enthusiastically'
    ],
    ARRAY[
        'Unshakable calm, razor-sharp reflexes, and electric confidence',
        'Athletic, curvy-fit, and radiates main-character energy',
        'Down for anything from rooftop cocktails to late-night waffle house'
    ],
    'My biggest green flag:',
    'I can parallel park anything in one try and I never back down from a dare.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/jada-alston.jpg',
    ARRAY['/profiles/jada-alston-2.jpg', '/profiles/jada-alston-3.jpg'],
    102
),
(
    'rachel-zimmerman',
    'Rachel Zimmerman',
    27,
    'woman',
    'Editorial Hair Colorist',
    'Nashville, TN',
    'Painting lived-in copper and honey balayage for touring musicians in East Nashville, then catching dive-bar honky-tonk sets after work. Big personality, effortless style, and lethal at darts.',
    ARRAY[
        'Will gently roast your ex''s terrible box-dye job',
        'Changes her own hair gloss every six weeks on impulse',
        'Sings way too loudly in the passenger seat on highway drives'
    ],
    ARRAY[
        'Knows every cool underground band before they blow up',
        'Fun, warm, and makes everyone at the table feel like an old friend',
        'Loves lake days, vintage denim, and spontaneous road trips'
    ],
    'Swipe right if:',
    'You''re ready to lose at darts, split hot chicken, and dance to a steel guitar.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/rachel-zimmerman.jpg',
    ARRAY['/profiles/rachel-zimmerman-2.jpg', '/profiles/rachel-zimmerman-3.jpg'],
    103
),
(
    'dana-goldberg',
    'Dana Goldberg',
    30,
    'woman',
    'Stand-Up Comedian',
    'Chicago, IL',
    'Headlining late sets in Logan Square and turning minor personal disasters into tight five-minute bits. Thick curls, plush curves, razor-sharp timing, and way softer than my stage persona lets on.',
    ARRAY[
        'If you do something bizarre on date two, it''s going in Friday''s set',
        'Orders an iced coffee in 18-degree Chicago wind',
        'Talks at 1.5x speed when she''s excited'
    ],
    ARRAY[
        'Will make you laugh until your ribs hurt before appetizers arrive',
        'Confident, curvy, and totally comfortable taking the lead',
        'Knows every 2 AM diner and hidden basement bar in Chicago'
    ],
    'Don''t swipe right unless:',
    'You can dish out banter as fast as you take it and you respect a proper tavern-style pizza.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/dana-goldberg.jpg',
    ARRAY['/profiles/dana-goldberg-2.jpg', '/profiles/dana-goldberg-3.jpg'],
    104
),
(
    'kelly-morrison',
    'Kelly Morrison',
    32,
    'woman',
    'Sailboat Charter Captain',
    'Annapolis, MD',
    'Skippering a 44-foot sloop across the Chesapeake Bay all summer and sailing south to the Exumas every winter. Sun-bleached, strong-handed, and unbeatable at tying knots and mixing dark-and-stormys.',
    ARRAY[
        'Checks barometric pressure and tide tables before picking a date night',
        'Will gently make fun of you if you call the bow ''the pointy front''',
        'Never wears heels—boat shoes or barefoot only'
    ],
    ARRAY[
        'Sunset anchorages with chilled white wine and zero crowds',
        'Calm, capable, and seriously sexy in command of a helm',
        'Sun-bronzed, athletic, and loves sleeping under open hatches'
    ],
    'Perfect weekend:',
    'Drop anchor in a quiet cove, swim off the stern, grill fresh mahi, and wake up on the water.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/kelly-morrison.jpg',
    ARRAY['/profiles/kelly-morrison-2.jpg', '/profiles/kelly-morrison-3.jpg'],
    105
),
(
    'emily-hartwell',
    'Emily Hartwell',
    34,
    'woman',
    'Equine Veterinarian',
    'Lexington, KY',
    'Doctoring thoroughbreds across Bluegrass horse farms from dawn till dusk, then pouring neat Kentucky bourbon on my back porch. Steady hands, muddy boots, and zero patience for fragile egos.',
    ARRAY[
        'Her truck is basically a rolling pharmacy with hay in the cupholders',
        'Occasionally gets paged at midnight for a colicking mare',
        'Stronger grip strength than most guys who swipe on her'
    ],
    ARRAY[
        'Calm, nurturing, and fiercely capable in any crisis',
        'Tall, toned, and looks jaw-dropping when she cleans up for dinner',
        'Knows every hidden bourbon distillery and quiet country inn'
    ],
    'You should swipe right if:',
    'You love animals, good bourbon, and a woman who isn''t afraid to get her boots dirty.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/emily-hartwell.jpg',
    ARRAY['/profiles/emily-hartwell-2.jpg', '/profiles/emily-hartwell-3.jpg'],
    106
),
(
    'evelyn-hsu',
    'Evelyn Hsu',
    33,
    'woman',
    'Fine Art Conservator',
    'Philadelphia, PA',
    'Restoring 19th-century oil paintings under microscope lamps at the museum by day and hunting down the best hand-pulled noodles in Chinatown by night. Patient, observant, and dangerously good at reading people.',
    ARRAY[
        'Stands way too close to museum paintings checking for varnish yellowing',
        'Owns seven different pairs of magnifying loupes',
        'Quietly judges crooked wall art in your living room'
    ],
    ARRAY[
        'Graceful, thoughtful, and secretly hilarious once you break the ice',
        'Appreciates craftsmanship, good wine, and unhurried evenings',
        'Touches everything with deliberate, unforgettable care'
    ],
    'My idea of a great night:',
    'Gallery opening, spicy dan dan noodles, and a long walk home through Rittenhouse Square.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/evelyn-hsu.jpg',
    ARRAY['/profiles/evelyn-hsu-2.jpg', '/profiles/evelyn-hsu-3.jpg'],
    107
),
(
    'gabriella-silva',
    'Gabriella Silva',
    25,
    'woman',
    'Pilates Studio Instructor',
    'Miami, FL',
    'Teaching reformer Pilates in Coconut Grove by morning and dancing salsa barefoot on beach decks by night. Sun-kissed, endlessly energetic, and guaranteed to make your core sore in more ways than one.',
    ARRAY[
        'Subtly corrects your posture while we''re standing in line for coffee',
        'Owns thirty matching pastel athletic sets',
        'Will drag you to a 7 AM beach walk after a late night out'
    ],
    ARRAY[
        'Radiant Miami warmth with a playful, flirty smile',
        'Sculpted curvy-fit physique and effortless grace',
        'Makes killer Cuban cafecito and loves spontaneous boat days'
    ],
    'Green flag I look for:',
    'Good rhythm, sunblock in the glovebox, and zero fear of looking silly on a dance floor.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/gabriella-silva.jpg',
    ARRAY['/profiles/gabriella-silva-2.jpg', '/profiles/gabriella-silva-3.jpg'],
    108
),
(
    'roxanne-keller',
    'Roxanne Keller',
    28,
    'woman',
    'Neon Sign Artist',
    'Tucson, AZ',
    'Bending glowing glass neon tubes in a dusty desert workshop and hunting vintage motel signs across the Southwest. Electric energy, dry humor, and deeply into midnight desert stargazing.',
    ARRAY[
        'Will make you pull over on a dark highway to photograph a buzzing diner sign',
        'Her living room is lit entirely in warm magenta and turquoise glow',
        'Slight adrenaline junkie with a drawer full of band tees'
    ],
    ARRAY[
        'Creative, fiercely independent, and never boring for a second',
        'Makes every road trip feel like an indie road movie',
        'Passionate, tactile, and loves late-night rooftop hangs'
    ],
    'Best spontaneous date:',
    'Drive up Mount Lemmon at sunset with takeout tacos and a blanket in the trunk.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/roxanne-keller.jpg',
    ARRAY['/profiles/roxanne-keller-2.jpg', '/profiles/roxanne-keller-3.jpg'],
    109
),
(
    'leila-manalo',
    'Leila Manalo',
    29,
    'woman',
    'Travel Photographer',
    'Honolulu, HI',
    'Shooting coastal architecture and surf stories across the Pacific, home-based on Oahu with two film cameras and a perpetually packed carry-on. Warm island energy, sharp eye, and always chasing golden hour.',
    ARRAY[
        'Will make you pause mid-bite because the sunlight just hit your plate perfectly',
        'Disappears to Bali or Lisbon for ten days with 48 hours notice',
        'Has zero chill about bad hotel coffee'
    ],
    ARRAY[
        'Takes the best candid photos of you without making it awkward',
        'Sun-bronzed, fit, and radiates calm, adventurous charm',
        'Cooks killer garlic shrimp and loves midnight ocean swims'
    ],
    'Where should we go first?',
    'North Shore poke bowls, cliff-jumping at Waimea, and sunset Mai Tais.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/leila-manalo.jpg',
    ARRAY['/profiles/leila-manalo-2.jpg', '/profiles/leila-manalo-3.jpg'],
    110
),
(
    'paige-donovan',
    'Paige Donovan',
    26,
    'woman',
    'Concert Lighting Designer',
    'Denver, CO',
    'Programming light rigs for Red Rocks amphitheater shows and touring indie bands all summer. Night owl, mountain-town tomboy with a flirty streak, and always has backstage wristbands.',
    ARRAY[
        'Stares at the ceiling trusses instead of the band during live shows',
        'Her wardrobe is 80% black crewnecks and 20% festival sundresses',
        'Drinks espresso at 8 PM before soundcheck'
    ],
    ARRAY[
        'Best concert dates of your entire life, guaranteed',
        'Quick-witted, grounded, and endlessly fun after midnight',
        'Loves hot springs, dive-bar pool, and Sunday pancake stacks'
    ],
    'Best perk of dating me:',
    'Side-stage views at Red Rocks and someone who never gets stressed under pressure.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/paige-donovan.jpg',
    ARRAY['/profiles/paige-donovan-2.jpg', '/profiles/paige-donovan-3.jpg'],
    111
),
(
    'katie-petersen',
    'Katie Petersen',
    31,
    'woman',
    'Pediatric Speech Therapist',
    'Minneapolis, MN',
    'Helping little kids find their voice all week, then unwinding on Lake Harriet with a paddleboard, a patio cider, and a great book. Sweet Midwestern charm with a delightfully naughty sense of humor.',
    ARRAY[
        'Will accidentally use her gentle teacher voice when you''re being stubborn',
        'Way too competitive at board games and backyard cornhole',
        'Cries at every single dog commercial'
    ],
    ARRAY[
        'Radiates warmth, kindness, and effortless curvy confidence',
        'Best listener you''ve ever met—and an even better kisser',
        'Bakes brown-butter chocolate chip cookies on snowy Sundays'
    ],
    'You''ll fall for me when:',
    'We spend a whole summer afternoon on a lake dock and forget to check our phones.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/katie-petersen.jpg',
    ARRAY['/profiles/katie-petersen-2.jpg', '/profiles/katie-petersen-3.jpg'],
    112
),
(
    'sora-watanabe',
    'Sora Watanabe',
    35,
    'woman',
    'Bespoke Perfumer',
    'San Francisco, CA',
    'Blending small-batch hinoki, bergamot, and black-fig fragrances in my Hayes Valley atelier. Calm, sensory-obsessed, and guaranteed to smell better than anyone else in the room.',
    ARRAY[
        'Will subtly sniff your collar on the first hug to identify your cologne',
        'Refuses to step foot inside any candle store at the mall',
        'Prefers foggy coastal drives to sunny beach crowds'
    ],
    ARRAY[
        'Intoxicating presence, velvet voice, and exquisite taste',
        'Will blend a custom signature scent just for you',
        'Loves Michelin-level ramen, quiet galleries, and slow nights in'
    ],
    'I''m a sucker for:',
    'Cedar smoke, rainy evenings in the city, and someone who takes their time.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/sora-watanabe.jpg',
    ARRAY['/profiles/sora-watanabe-2.jpg', '/profiles/sora-watanabe-3.jpg'],
    113
),
(
    'samantha-reeves',
    'Samantha Reeves',
    24,
    'woman',
    'Scuba Divemaster',
    'Key West, FL',
    'Guiding reef and shipwreck dives off the Florida Keys every morning and catching sunset bands on Duval Street by night. Salt-haired, sun-bronzed, and allergic to winter coats.',
    ARRAY[
        'Calls 68 degrees ''freezing'' and breaks out a parka',
        'Her bike has a rusted basket and no working brakes',
        'Will talk you into a spontaneous night dive on vacation'
    ],
    ARRAY[
        'Sun-soaked, fearless, and radiates pure island-girl fun',
        'Toned, bronzed, and looks unreal in a bikini or cutoffs',
        'Knows every hidden sandbar and key lime pie spot in the Keys'
    ],
    'Ideal first date:',
    'Sunset kayak out to the sandbar with cold beers and zero itinerary.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/samantha-reeves.jpg',
    ARRAY['/profiles/samantha-reeves-2.jpg', '/profiles/samantha-reeves-3.jpg'],
    114
),
(
    'molly-gallant',
    'Molly Gallant',
    30,
    'woman',
    'Food Truck Chef & Owner',
    'Portland, ME',
    'Slung lobster rolls and crispy duck-fat fries out of my custom coastal truck all day, now looking for someone to share oysters and natural wine in the Old Port. Fierce work ethic, strong arms, and great appetite.',
    ARRAY[
        'Tastes your dish before you even pick up your fork',
        'Has tiny kitchen-burn scars on her wrists and swears like a line cook',
        'Refuses to eat bad chain-restaurant seafood'
    ],
    ARRAY[
        'Will cook you the greatest hangover breakfast of your entire life',
        'Energetic, earthy, and effortlessly sexy in a rolled-sleeve tee',
        'Loves coastal hikes, cold ocean plunges, and wood-fired nights'
    ],
    'You should swipe right if:',
    'You love eating well, laughing loud, and aren''t intimidated by a woman who runs her own kitchen.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/molly-gallant.jpg',
    ARRAY['/profiles/molly-gallant-2.jpg', '/profiles/molly-gallant-3.jpg'],
    115
),
(
    'caleb-dempsey',
    'Caleb Dempsey',
    29,
    'man',
    'Head Craft Brewer',
    'Asheville, NC',
    'Spending 50 hours a week coaxing piney West Coast IPAs and crisp Czech pilsners out of stainless steel tanks. Built like a guy who actually tastes every batch, with a dog named Hops and a porch cooler that is never empty.',
    ARRAY[
        'Will gently judge you if you order a hazy IPA that tastes like mango juice',
        'Always smells faintly of toasted malted barley and wet cedar',
        'Owns fourteen pairs of identical rubber brewing boots'
    ],
    ARRAY[
        'Gives legendary bear hugs and remembers your exact favorite beer style',
        'Smokes a mean pork shoulder on Sundays for the whole friend group',
        'Zero ego—happily lets you pick the road-trip playlist'
    ],
    'The quickest way to my heart is:',
    'Splitting a basket of pretzel bites and arguing over which brewery in town actually has the cleanest lager.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/caleb-dempsey.jpg',
    ARRAY['/profiles/caleb-dempsey-2.jpg', '/profiles/caleb-dempsey-3.jpg'],
    116
),
(
    'milo-crawford',
    'Milo Crawford',
    26,
    'man',
    'Studio Session Drummer',
    'Nashville, TN',
    'Laying down pocket grooves for indie soul records by day and sneaking into late-night jazz jams on East Side by night. My internal metronome is rock solid, my sleep schedule is a rumor, and my forearms have done the work.',
    ARRAY[
        'Taps complex polyrhythms on the steering wheel at every single red light',
        'Has a trunk permanently full of cymbal bags and snare cases',
        'Gets genuinely emotional about vintage 1970s snare drum tuning'
    ],
    ARRAY[
        'Impeccable rhythm and endless stamina in every sense of the phrase',
        'Makes custom vinyl playlists for people he likes',
        'Calm, grounded energy that makes loud rooms feel peaceful'
    ],
    'My most irrational opinion:',
    'You can tell everything you need to know about a person by whether they clap on the 1 and 3 or the 2 and 4.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/milo-crawford.jpg',
    ARRAY['/profiles/milo-crawford-2.jpg', '/profiles/milo-crawford-3.jpg'],
    117
),
(
    'toby-bergman',
    'Toby Bergman',
    25,
    'man',
    'Head Climbing Route-Setter',
    'Boulder, CO',
    'Bolting colorful plastic puzzles onto overhanging walls all week and chasing sandstone boulders in the Flatirons on weekends. Perpetually dusted in chalk, fueled by breakfast burritos, and always down for a spontaneous hot-springs drive.',
    ARRAY[
        'His hands feel like 80-grit sandpaper from gripping granite crimps',
        'Evaluates every brick building we walk past for climbable handholds',
        'Owns more pairs of climbing shoes than normal street shoes'
    ],
    ARRAY[
        'Patient, encouraging teacher who will happily belay you all afternoon',
        'Ridiculous grip strength and effortlessly carries all the groceries in one trip',
        'Always has extra snacks, sunscreen, and a fleece in his Subaru'
    ],
    'Don''t be mad if I:',
    'Turn a casual Sunday hike into a three-hour detour because I spotted a cool granite overhang off the trail.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/toby-bergman.jpg',
    ARRAY['/profiles/toby-bergman-2.jpg', '/profiles/toby-bergman-3.jpg'],
    118
),
(
    'haruto-nakamura',
    'Haruto Nakamura',
    31,
    'man',
    'Artisanal Ramen Chef',
    'Portland, OR',
    'Simmering 18-hour tonkotsu broth and hand-cutting alkaline noodles from scratch at a 14-seat counter in Hawthorne. Quietly intense during dinner rush, hopelessly goofy once the apron comes off and the Sapporo is poured.',
    ARRAY[
        'Will politely leave a restaurant if the soft-boiled egg yolk is overcooked',
        'Smells like roasted garlic, kombu, and sesame oil after every shift',
        'Takes his Japanese chef knives on vacation like emotional support pets'
    ],
    ARRAY[
        'Will cook you a life-changing midnight bowl of noodles when you''re tired',
        'Obsessively attentive to tiny details that make people feel cared for',
        'Dry, deadpan sense of humor that catches you completely off guard'
    ],
    'My love language is:',
    'Sliding an extra marinated egg and crispy chashu into your bowl without saying a word.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/haruto-nakamura.jpg',
    ARRAY['/profiles/haruto-nakamura-2.jpg', '/profiles/haruto-nakamura-3.jpg'],
    119
),
(
    'wesley-corbett',
    'Wesley Corbett',
    34,
    'man',
    'Scenic Helicopter Tour Pilot',
    'Sedona, AZ',
    'Flying tourists over red rock canyons and hidden waterfalls for a living, which means I''m calm under pressure and terrible at small talk about office cubicles. Looking for a co-pilot who loves desert sunsets and cold margaritas.',
    ARRAY[
        'Checks wind-shear forecasts before deciding where to eat patio dinner',
        'Has permanent aviator-sunglasses tan lines from April to November',
        'Uses phonetic alphabet when spelling his last name to baristas'
    ],
    ARRAY[
        'Steady hands, calm voice, and zero panic in literally any situation',
        'Knows every secluded stargazing spot in northern Arizona',
        'Will surprise you with a sunset flight over the canyons on a random Tuesday'
    ],
    'Best perk of dating me:',
    'Skipping weekend highway traffic and seeing the best views in the Southwest from 1,500 feet up.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/wesley-corbett.jpg',
    ARRAY['/profiles/wesley-corbett-2.jpg', '/profiles/wesley-corbett-3.jpg'],
    120
),
(
    'jonah-feldman',
    'Jonah Feldman',
    30,
    'man',
    'Voiceover & Animation Actor',
    'Burbank, CA',
    'I''m the voice of a grumpy cartoon badger, three fantasy RPG dwarves, and at least one regional mattress commercial. Big laugh, soft belly, velvety baritone, and a closet padded with acoustic foam that doubles as my office.',
    ARRAY[
        'Breaks into accents mid-argument to make you laugh so he wins',
        'Refuses to drink iced beverages before a big recording session',
        'Will read restaurant menus aloud like a dramatic movie trailer'
    ],
    ARRAY[
        'Can read you to sleep in the most ridiculously soothing voice on earth',
        'Warm, cuddly, and endlessly quick-witted at dinner parties',
        'Genuinely thrilled to celebrate his friends'' wins louder than anyone'
    ],
    'Weirdest hidden talent:',
    'Doing a spot-on Victorian ghost impression while ordering drive-thru tacos at 1 AM.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/jonah-feldman.jpg',
    ARRAY['/profiles/jonah-feldman-2.jpg', '/profiles/jonah-feldman-3.jpg'],
    121
),
(
    'nico-valdez',
    'Nico Valdez',
    24,
    'man',
    'Concrete Skate Park Designer',
    'San Diego, CA',
    'Drafting swooping concrete bowls and street plazas all week, then testing every curb myself before we open the gates. Half Mexican, half Filipino, 100% covered in concrete dust and taco-shop salsa.',
    ARRAY[
        'Stops mid-walk to admire the transition angle of a random bank or stair rail',
        'Still wears his beat-up suede skate shoes to nice dinners',
        'Has at least four half-finished sketchbooks spread across his coffee table'
    ],
    ARRAY[
        'Endlessly creative eye and builds cool custom furniture for his apartment',
        'Laid-back, sunny optimism that makes even errands feel like an adventure',
        'Knows every hidden beach cove and late-night burrito window in SoCal'
    ],
    'My ideal Sunday looks like:',
    'Morning surf check, sketching new bowl layouts over horchata cold brew, and sunset tacos by the cliffs.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/nico-valdez.jpg',
    ARRAY['/profiles/nico-valdez-2.jpg', '/profiles/nico-valdez-3.jpg'],
    122
),
(
    'kai-kahananui',
    'Kai Kahananui',
    33,
    'man',
    'Tiki Bar Owner & Rum Curator',
    'Honolulu, HI',
    'Running a hidden bamboo-lined tiki sanctuary with 140 rare rums, hand-carved mugs, and zero watered-down pineapple juice. Big Hawaiian uncle energy in a 33-year-old package—warm, loud laugh, and always cooking too much kalua pork.',
    ARRAY[
        'Will politely lecture you for ten minutes on the difference between Jamaican funk and agricole rum',
        'Owns thirty vintage aloha shirts and considers them formalwear',
        'Calls everyone ''cousin'' by the second drink'
    ],
    ARRAY[
        'Makes the best Mai Tai of your entire life from fresh-pressed lime and house orgeat',
        'Radiates effortless warmth and makes every newcomer feel like family',
        'Gives the world''s most comfortable, grounding hugs'
    ],
    'I''ll brag about you to my friends if:',
    'You love good rum, don''t mind sandy car seats, and appreciate a midnight plate of garlic shrimp.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/kai-kahananui.jpg',
    ARRAY['/profiles/kai-kahananui-2.jpg', '/profiles/kai-kahananui-3.jpg'],
    123
),
(
    'rowan-fletcher',
    'Rowan Fletcher',
    32,
    'man',
    'Master Falconer & Raptor Handler',
    'Bozeman, MT',
    'Rehabilitating red-tailed hawks and flying Harris''s hawks across wide Montana valleys. Equal parts quiet naturalist and medieval wizard—minus the robe, plus a very dusty pickup truck.',
    ARRAY[
        'There is definitely a separate freezer in his mudroom strictly for quail',
        'Speaks more gently to a peregrine falcon than to most strangers',
        'Wears waxed canvas jackets even when it''s 70 degrees out'
    ],
    ARRAY[
        'Unshakable patience and calm, observant presence',
        'Knows every wildflower, bird call, and hidden trail in the Rockies',
        'Makes incredible cast-iron sourdough pancakes after early morning hikes'
    ],
    'The most unusual thing in my daily routine:',
    'Weighing a mildly annoyed Harris''s hawk on a kitchen scale before breakfast.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/rowan-fletcher.jpg',
    ARRAY['/profiles/rowan-fletcher-2.jpg', '/profiles/rowan-fletcher-3.jpg'],
    124
),
(
    'luca-ferrari',
    'Luca Ferrari',
    27,
    'man',
    'Club Tennis Coach',
    'Santa Barbara, CA',
    'Teaching topspin forehands under California palms all morning and chasing sunset swims in the Pacific by five. Italian-American, shamelessly competitive at board games, and always down for handmade pasta and cold Aperol.',
    ARRAY[
        'Quietly critiques your footwork even when we''re just playing mini-golf',
        'Has a sock tan line sharp enough to cut glass',
        'Gets overly dramatic if someone snaps dry spaghetti in half'
    ],
    ARRAY[
        'Endless playful energy and effortlessly flirty charm',
        'Cooks authentic carbonara from scratch without a single drop of cream',
        'Genuinely cheers louder for your wins than his own'
    ],
    'Green flag I look for:',
    'Someone who will talk trash during a friendly doubles match and then split a tiramisu right after.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/luca-ferrari.jpg',
    ARRAY['/profiles/luca-ferrari-2.jpg', '/profiles/luca-ferrari-3.jpg'],
    125
),
(
    'silas-fitzpatrick',
    'Silas Fitzpatrick',
    35,
    'man',
    'Custom Acoustic Guitar Luthier',
    'Burlington, VT',
    'Hand-carving Sitka spruce and mahogany into custom acoustic guitars in a converted barn overlooking Lake Champlain. Smells like cedar shavings, drinks his coffee black, and takes his time with everything worth doing right.',
    ARRAY[
        'Can spend forty minutes explaining wood humidity and bracing acoustics',
        'Always has fine sawdust trapped in the cuffs of his jeans',
        'Takes six months to finish a guitar and refuses to rush a single coat of lacquer'
    ],
    ARRAY[
        'Incredible with his hands and fixes anything around the house without being asked',
        'Thoughtful, grounded listener who actually remembers the little stories you tell',
        'Will play soft acoustic folk on the porch while it rains'
    ],
    'Something I''m weirdly proud of:',
    'Building a parlor guitar from a single fallen Vermont maple tree and hearing it played on stage.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/silas-fitzpatrick.jpg',
    ARRAY['/profiles/silas-fitzpatrick-2.jpg', '/profiles/silas-fitzpatrick-3.jpg'],
    126
),
(
    'brendan-scully',
    'Brendan Scully',
    34,
    'man',
    'Drive-Time Sports Radio Host',
    'Chicago, IL',
    'Arguing about Cubs bullpen decisions and Bears fourth-down calls on live afternoon radio so I can be completely chill and affectionate off the air. Loud laugh, soft dad-bod, strong opinions on tavern-style pizza.',
    ARRAY[
        'Accidentally slips into his smooth broadcaster voice when ordering takeout',
        'Still emotionally recovering from a 2018 playoff game',
        'Has a spreadsheet ranking every Italian beef stand in Chicagoland'
    ],
    ARRAY[
        'Zero awkward silences—can charm your parents in under four minutes',
        'Generous, loyal teddy bear who brings soup the second you sniffle',
        'Always scores last-minute box seats and shares the good snacks'
    ],
    'My biggest non-negotiable:',
    'Thin-crust tavern-cut pizza beats deep dish nine nights out of ten—fight me over cold beers.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/brendan-scully.jpg',
    ARRAY['/profiles/brendan-scully-2.jpg', '/profiles/brendan-scully-3.jpg'],
    127
),
(
    'mateo-guerrero',
    'Mateo Guerrero',
    28,
    'man',
    'Large-Scale Street Muralist',
    'Miami, FL',
    'Climbing scaffolding at sunrise to paint four-story tropical murals across Wynwood and Little Havana. Paint flecks on my forearms, salsa playing from a Bluetooth speaker, and always chasing the best cafecito in town.',
    ARRAY[
        'Every single white t-shirt he owns has permanent cobalt-blue spray paint on the hem',
        'Pulls over the car to photograph cool shadows on blank brick walls',
        'Shows up five minutes late because he stopped to pet a neighborhood bodega cat'
    ],
    ARRAY[
        'Passionate, romantic, and sees beauty in places everyone else walks past',
        'Great dancer who will happily spin you around the kitchen while dinner simmers',
        'Hand-paints thoughtful birthday cards that beat anything from a store'
    ],
    'First date vibe I love:',
    'Walking an art district with cold Cuban coffee, then sneaking down to the beach after dark.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/mateo-guerrero.jpg',
    ARRAY['/profiles/mateo-guerrero-2.jpg', '/profiles/mateo-guerrero-3.jpg'],
    128
),
(
    'dylan-mccoy',
    'Dylan McCoy',
    26,
    'man',
    'Scuba Divemaster & Reef Guide',
    'Key West, FL',
    'Leading reef dives and shipwreck explorations five days a week, which means my hair is permanently salt-cured and I communicate remarkably well in hand signals. Looking for someone who loves ocean air and barefoot evenings.',
    ARRAY[
        'Owns zero dress shoes and considers leather flip-flops formal attire',
        'Points out parrotfish and barracudas like he''s introducing old college buddies',
        'His truck smells permanently like wet neoprene and coconut sunscreen'
    ],
    ARRAY[
        'Unflappable calm under pressure and makes nervous first-time divers feel completely safe',
        'Always up for sunrise paddleboarding or spontaneous island road trips',
        'Warm, affectionate, and genuinely lives in the moment off his phone'
    ],
    'My happy place is:',
    'Fifty feet underwater hovering over a coral head, followed by cold limeade on the boat deck.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/dylan-mccoy.jpg',
    ARRAY['/profiles/dylan-mccoy-2.jpg', '/profiles/dylan-mccoy-3.jpg'],
    129
),
(
    'samir-kulkarni',
    'Samir Kulkarni',
    29,
    'man',
    'Indie Comic Book Illustrator',
    'Brooklyn, NY',
    'Inking sci-fi graphic novels in a sunlit Bushwick loft fueled by cardamom chai and 90s hip-hop. Slightly ink-stained fingers, sharp dry humor, and I will almost certainly doodle you on a coffee shop napkin.',
    ARRAY[
        'Has three-hour debates about panel pacing and Jack Kirby''s cosmic art',
        'Forgets to eat lunch when he''s in the middle of a good splash page',
        'Apartment shelves are 85% graphic novels and 15% rare action figures'
    ],
    ARRAY[
        'Notices the tiniest endearing quirks about you and turns them into inside jokes',
        'Thoughtful, creative date planner who knows every hidden indie cinema in NYC',
        'Makes phenomenal homemade masala chai and crispy dosa on lazy Sundays'
    ],
    'Way to win me over:',
    'Browse a dusty used bookstore with me for an hour, then argue over the best dumplings in Chinatown.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/samir-kulkarni.jpg',
    ARRAY['/profiles/samir-kulkarni-2.jpg', '/profiles/samir-kulkarni-3.jpg'],
    130
),
(
    'rafael-castillo',
    'Rafael Castillo',
    33,
    'man',
    'Small-Batch Mezcal Distiller',
    'Tucson, AZ',
    'Splitting time between wild agave harvests in Oaxaca and running our family''s small-batch desert tasting room in Tucson. Slow-sipping, wood-smoke-scented, and deeply allergic to rushing a good evening.',
    ARRAY[
        'Visibly winces if you suggest taking mezcal as a shot with lime and salt',
        'Will describe the mineral notes of volcanic soil with complete sincerity',
        'Always brings his own clay copitas to backyard dinner parties'
    ],
    ARRAY[
        'Sensual, unhurried energy that makes a Tuesday night feel like a vacation',
        'Incredible cook who makes mole from scratch over two days',
        'Deeply loyal, family-oriented, and speaks fluent Spanish when he''s teasing you'
    ],
    'My simple pleasure:',
    'Desert rain hitting warm creosote while a vinyl bolero record spins and dinner is on the grill.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/rafael-castillo.jpg',
    ARRAY['/profiles/rafael-castillo-2.jpg', '/profiles/rafael-castillo-3.jpg'],
    131
),
(
    'ethan-sorensen',
    'Ethan Sorensen',
    27,
    'man',
    'National Park Botanist',
    'Bend, OR',
    'Mapping rare alpine wildflowers across the Cascades and keeping invasive weeds out of our favorite meadows. Mild-mannered plant nerd with good hiking boots, a beat-up film camera, and way too many houseplants.',
    ARRAY[
        'Stops every 200 yards on a hike to whisper Latin moss names into a field notebook',
        'His living room is basically a humid greenhouse with a couch in the middle',
        'Gets genuinely sad when people step off-trail to take meadow photos'
    ],
    ARRAY[
        'Will nurse your dying fiddle-leaf fig back to full glory in two weeks',
        'Gentle, kind, and always packs trail mix and extra wool socks',
        'Knows the exact week every mountain pass bursts into lupine bloom'
    ],
    'Ask me about:',
    'The time a marmot stole my entire field lunch and stared me down while eating my sandwich.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/ethan-sorensen.jpg',
    ARRAY['/profiles/ethan-sorensen-2.jpg', '/profiles/ethan-sorensen-3.jpg'],
    132
),
(
    'adrian-novak',
    'Adrian Novak',
    31,
    'man',
    'Feature Film Colorist',
    'Los Angeles, CA',
    'Sitting in a pitch-black Silver Lake suite making indie movies look like nostalgic 1970s dreams. Mildly obsessed with golden-hour light, natural wine, and finding the exact right vintage lamp for my apartment.',
    ARRAY[
        'Will quietly adjust the picture settings on your TV the first time he visits',
        'Describes sunsets using color-grading terms like ''warm midtone lift''',
        'Wears head-to-toe black so often he looks like a friendly Scandinavian architect'
    ],
    ARRAY[
        'Takes ridiculously flattering candid photos of you without ever trying',
        'Calm, observant, and gives thoughtful, deeply personal gifts',
        'Makes Sunday night movie marathons feel like a private film festival'
    ],
    'My toxic trait is:',
    'Turning off ''motion smoothing'' on every friend''s television the second they leave the room.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/adrian-novak.jpg',
    ARRAY['/profiles/adrian-novak-2.jpg', '/profiles/adrian-novak-3.jpg'],
    133
),
(
    'gavin-rooney',
    'Gavin Rooney',
    35,
    'man',
    'Indie Record Shop Owner',
    'Minneapolis, MN',
    'Curating dusty soul 45s, 90s shoegaze pressings, and local punk tapes from my corner shop in Uptown. Built for Minnesota winters, fluent in obscure B-sides, and never too cool to sing along to Fleetwood Mac in the car.',
    ARRAY[
        'Judges you a tiny bit if your turntable has built-in plastic speakers',
        'Owns 4,000 records and still insists he ''only grabbed two'' at estate sales',
        'Always wearing a faded flannel even in July'
    ],
    ARRAY[
        'Zero pretension—genuinely loves helping people discover their new favorite band',
        'Cozy, funny, and makes the ultimate Sunday morning pancake-and-vinyl spread',
        'Loyal to the bone and remembers every concert you''ve ever mentioned wanting to see'
    ],
    'The best compliment I''ve ever received:',
    'That hanging out in my living room feels like being hugged by a warm wool blanket with a great soundtrack.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/gavin-rooney.jpg',
    ARRAY['/profiles/gavin-rooney-2.jpg', '/profiles/gavin-rooney-3.jpg'],
    134
),
(
    'tarek-mansour',
    'Tarek Mansour',
    30,
    'man',
    'Sports & Deep-Tissue Massage Therapist',
    'Austin, TX',
    'Fixing marathoners'' calves and stressed-out shoulders all day in South Congress. Lebanese-American, strong warm hands, unapologetic garlic-sauce enthusiast, and guaranteed to ruin you for amateur backrubs forever.',
    ARRAY[
        'Instantly notices your uneven posture from across a crowded bar',
        'Will randomly press a pressure point in your shoulder mid-hug until you groan',
        'Brings homemade toum to potlucks and expects you to eat it by the spoonful'
    ],
    ARRAY[
        'Literally trained to make your entire body melt into the mattress',
        'Deeply attentive, calm, and listens with his whole focus',
        'Cooks massive Mediterranean feasts on Sundays for everyone he loves'
    ],
    'What I bring to the table:',
    'Forty-five-minute shoulder massages without asking for anything in return, plus elite homemade hummus.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/tarek-mansour.jpg',
    ARRAY['/profiles/tarek-mansour-2.jpg', '/profiles/tarek-mansour-3.jpg'],
    135
),
(
    'simon-baxter',
    'Simon Baxter',
    28,
    'man',
    'High School Ceramics & Art Teacher',
    'Philadelphia, PA',
    'Teaching teenagers how to throw lopsided mugs on a pottery wheel and trying not to laugh when every sculpture accidentally looks mildly anatomical. Clay on my jeans, warm coffee in hand, and summers completely wide open.',
    ARRAY[
        'Has twelve handmade stoneware mugs in his cupboard and refuses to use matching ones',
        'Grades your restaurant doodle on a playful 1-to-10 rubric',
        'Leaves tiny dried flecks of terracotta clay on the passenger seat'
    ],
    ARRAY[
        'Infinite patience, huge heart, and actually loves his job',
        'Will let you try the pottery wheel on a late-night studio date (Ghost soundtrack optional)',
        'Summers off mean spontaneous road trips and slow weekday mornings'
    ],
    'My favorite part of the week:',
    'Unloading a warm kiln on Friday afternoon to see which glazes turned out like pure magic.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/simon-baxter.jpg',
    ARRAY['/profiles/simon-baxter-2.jpg', '/profiles/simon-baxter-3.jpg'],
    136
),
(
    'noah-aldridge',
    'Noah Aldridge',
    32,
    'man',
    'Broadway Production Stage Manager',
    'New York, NY',
    'Calling 240 lighting and fly-rail cues a night from a tiny headset booth in Midtown so the whole musical looks effortless. Crisp under chaos, nocturnal by nature, and always knows where to get great pasta at 11:30 PM.',
    ARRAY[
        'Gives gentle five-minute warnings before we need to leave the apartment',
        'Carries gaffer tape, throat lozenges, and a mini flashlight in every backpack',
        'His weekend is literally just Mondays'
    ],
    ARRAY[
        'Unflappable crisis manager who handles travel delays like a breeze',
        'Can snag house seats to sold-out shows and knows all the backstage gossip',
        'Thoughtful, sharp-witted, and plans immaculate late-night supper dates'
    ],
    'Dating me is like:',
    'Having a personal concierge who wears all black, carries emergency snacks, and makes you laugh backstage.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/noah-aldridge.jpg',
    ARRAY['/profiles/noah-aldridge-2.jpg', '/profiles/noah-aldridge-3.jpg'],
    137
),
(
    'kieran-finn',
    'Kieran Finn',
    29,
    'man',
    'Field Volcanologist & Geologist',
    'Seattle, WA',
    'Monitoring seismic tremors on Cascade stratovolcanoes and collecting basalt samples in Iceland and Hawaii. Equal parts rugged field scientist and hopeless nerd who gets excited about shiny rocks.',
    ARRAY[
        'Every windowsill in his apartment is lined with heavy unlabeled lava rocks',
        'Casually mentions pyroclastic flows over brunch like it''s small talk',
        'His hiking boots have literally melted slightly on the soles'
    ],
    ARRAY[
        'Wildly adventurous with the best travel stories you''ve ever heard',
        'Strong, steady, and carries the heavy pack up every steep trail',
        'Deeply curious about the world and loves learning what makes you tick'
    ],
    'Best story I can tell over drinks:',
    'Camping on the rim of an active volcano in Iceland while the northern lights danced overhead.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/kieran-finn.jpg',
    ARRAY['/profiles/kieran-finn-2.jpg', '/profiles/kieran-finn-3.jpg'],
    138
),
(
    'arjun-menon',
    'Arjun Menon',
    25,
    'man',
    'Planetarium Astronomer & Show Producer',
    'Denver, CO',
    'Flying audiences through Saturn''s rings under a 60-foot dome by day and hauling my backyard telescope into the Rockies at midnight. Hopeless romantic who knows every constellation and still gets butterflies on first dates.',
    ARRAY[
        'Will stop mid-kiss on a rooftop to point out Jupiter''s moons',
        'Gets mildly offended when people confuse astronomy with astrology (but still lets you read his birth chart)',
        'Owns way too many dark-blue starry socks'
    ],
    ARRAY[
        'Plans magical stargazing picnics with warm blankets and thermos chai',
        'Sweet, articulate, and radiates genuine boyish wonder',
        'Gives you his jacket before you even realize you''re cold'
    ],
    'My ideal night out:',
    'Late-night street tacos, driving thirty minutes past the city lights, and watching a meteor shower from the hood of my car.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/arjun-menon.jpg',
    ARRAY['/profiles/arjun-menon-2.jpg', '/profiles/arjun-menon-3.jpg'],
    139
),
(
    'connor-walsh',
    'Connor Walsh',
    24,
    'man',
    'Mobile Show-Dog Groomer',
    'Charleston, SC',
    'Driving a custom spa van around Charleston turning scruffy golden doodles and stubborn pugs into absolute royalty. Covered in puppy fur by 10 AM, golden-retriever energy myself, and guaranteed to win your dog over first.',
    ARRAY[
        'Will 100% greet your dog with full baby-talk before saying hello to you',
        'Always has stray dog treats rattling around in his jacket pockets',
        'Cries at any commercial featuring an old shelter hound'
    ],
    ARRAY[
        'Infinite gentleness, upbeat humor, and zero toxic masculinity',
        'Gives free luxury spa days to every friend''s rescue mutt',
        'Warm Southern manners paired with a wicked playful streak'
    ],
    'Immediate swipe right if:',
    'You have a dog I can spoil, or you''re ready to foster three puppies with me by next spring.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/connor-walsh.jpg',
    ARRAY['/profiles/connor-walsh-2.jpg', '/profiles/connor-walsh-3.jpg'],
    140
),
(
    'wyatt-keene',
    'Wyatt Keene',
    34,
    'man',
    'Urban & Rooftop Beekeeper',
    'Savannah, GA',
    'Tending 40 rooftop and backyard honeybee hives across historic Savannah and jarring wildflower honey for local bakeries. Slow Southern drawl, big warm belly, and surprisingly unbothered by a few hundred thousand buzzing coworkers.',
    ARRAY[
        'Brings a jar of raw tupelo honey to every single first date like a medieval suitor',
        'Will gently rescue a confused bumblebee with his bare hand mid-picnic',
        'Talks about queen-bee drama with more intensity than reality TV'
    ],
    ARRAY[
        'Steady, unhurried gentleman who makes you feel completely cherished',
        'Bakes flaky buttermilk biscuits from scratch on Saturday mornings',
        'Deep, rumbling laugh and the warmest bear hugs in Georgia'
    ],
    'Sweetest thing about me (literally):',
    'I keep five different seasonal honeys in my pantry and can pair the exact right one with your morning tea.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/wyatt-keene.jpg',
    ARRAY['/profiles/wyatt-keene-2.jpg', '/profiles/wyatt-keene-3.jpg'],
    141
),
(
    'liam-donovan',
    'Liam Donovan',
    26,
    'man',
    'Pro Marathon Pacer & Running Coach',
    'Boston, MA',
    'Getting paid to run steady 2:55 marathons across the country and talk strangers through mile 22 when their legs want to quit. Endlessly upbeat, fueled by maple-syrup waffles, and always ready for a post-run cold plunge.',
    ARRAY[
        'His alarm goes off at 5:15 AM even on weekends',
        'Casual ''short jog'' to him somehow means eight miles',
        'Owns seven pairs of neon running shoes lined up by mileage'
    ],
    ARRAY[
        'World-class hype man who genuinely believes you can do anything',
        'Incredible endurance, upbeat energy, and zero bad moods after coffee',
        'Happily spends Sunday afternoons sprawled on the couch eating pizza with you'
    ],
    'My superpower:',
    'Holding a full conversation while running a six-minute mile and making you laugh when you''re ready to give up.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/liam-donovan.jpg',
    ARRAY['/profiles/liam-donovan-2.jpg', '/profiles/liam-donovan-3.jpg'],
    142
),
(
    'eli-sutton',
    'Eli Sutton',
    33,
    'man',
    'Field Archaeologist',
    'Santa Fe, NM',
    'Mapping Ancestral Puebloan pottery sites across the Southwest six months a year and writing up digs over green-chile stew the other six. Less Indiana Jones whip-cracking, more patient brush-work and terrible punny dad jokes.',
    ARRAY[
        'Gets unreasonably excited about a two-inch shard of 900-year-old corrugated pottery',
        'Every pair of cargo pants he owns is permanently stained red desert clay',
        'Will take a forty-minute detour to visit an obscure roadside historical marker'
    ],
    ARRAY[
        'Fascinating storyteller who makes history feel alive and funny',
        'Steady, thoughtful, and completely unfazed by camping without cell service',
        'Cooks incredible New Mexican green-chile enchiladas from scratch'
    ],
    'What I''m secretly looking for:',
    'A partner in crime for desert road trips, dusty antique markets, and lazy Sunday crosswords.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/eli-sutton.jpg',
    ARRAY['/profiles/eli-sutton-2.jpg', '/profiles/eli-sutton-3.jpg'],
    143
),
(
    'max-brennan',
    'Max Brennan',
    31,
    'man',
    'Morning Broadcast Meteorologist',
    'Kansas City, MO',
    'Tracking Midwest supercells and pointing at an invisible green screen at 5 AM so you know whether to grab an umbrella. Polished in a suit on TV, hopelessly goofy in sweatpants by 2 PM, and genuinely thrilled by a good thunderstorm.',
    ARRAY[
        'In bed by 8:45 PM on weeknights unless you have a very compelling reason',
        'Checks Doppler radar before committing to any outdoor brunch reservation',
        'Still has a slight instinct to point dramatically at blank walls'
    ],
    ARRAY[
        'Always free for late-afternoon patio dates while everyone else is still at work',
        'Effortlessly charming, polite, and your mom will immediately adore him',
        'Makes killer iced coffee and loves watching summer lightning storms from the porch'
    ],
    'My most controversial take:',
    'A dramatic 75-degree summer thunderstorm beats a cloudless sunny day every single time.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/max-brennan.jpg',
    ARRAY['/profiles/max-brennan-2.jpg', '/profiles/max-brennan-3.jpg'],
    144
),
(
    'shane-strickland',
    'Shane Strickland',
    28,
    'man',
    'Film & TV Stunt Coordinator',
    'Atlanta, GA',
    'Choreographing car chases, wire flips, and bar fights on Georgia film sets so the lead actors look like action heroes. Surprisingly gentle off the clock, great at cooking steaks, and only moderately covered in cool bruises.',
    ARRAY[
        'Casually mentions ''taking a quick stair fall'' like it''s a trip to the dentist',
        'Can''t watch an action movie without pausing to explain how they hid the crash pad',
        'Owns a motorcycle that definitely makes your parents nervous'
    ],
    ARRAY[
        'Instantly protective, fearless, and surprisingly soft-spoken one-on-one',
        'Wildly athletic, confident, and picks you up effortlessly without breaking a sweat',
        'Always makes sure everyone around him feels safe, respected, and laughing'
    ],
    'Two truths and a lie:',
    'I''ve been set on fire twice for work, I''ve jumped off a moving train, and I can fold a fitted sheet properly.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/shane-strickland.jpg',
    ARRAY['/profiles/shane-strickland-2.jpg', '/profiles/shane-strickland-3.jpg'],
    145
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
