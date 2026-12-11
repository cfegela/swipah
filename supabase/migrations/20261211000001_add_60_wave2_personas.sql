-- Migration: 20261211000001_add_60_wave2_personas.sql
-- Add 60 new late-30s to late-40s personas (30 women, 30 men; ages 37-49; order_idx 146..205).

INSERT INTO public.catalog_profiles (
    slug, name, age, gender, occupation, location, bio, red_flags, green_flags, prompt_question, prompt_answer, avatar_svg, avatar_url, extra_photos, order_idx
) VALUES
(
    'carla-deangelo',
    'Carla DeAngelo',
    43,
    'woman',
    '24-Hour Diner Owner',
    'Hoboken, NJ',
    'Third-generation owner of a neon-lit Jersey diner where the coffee is strong and the disco fries save lives at 2 AM. Loud laugh, soft curves, and I can flip four omelets while roasting your fantasy football lineup.',
    ARRAY[
        'Calls everyone ''hon'' until she actually likes you, then roasts you mercilessly',
        'Her sleep schedule is a chaotic mix of 5 AM prep shifts and midnight pie runs',
        'Will judge you forever if you tip under 20 percent'
    ],
    ARRAY[
        'Makes the best Sunday gravy and late-night French toast in Hudson County',
        'Fiercely loyal, warm, and always has your back',
        'Unapologetically sensual and loves a slow weekend morning in bed'
    ],
    'The way to win me over is:',
    'Sit at the counter during the dinner rush, keep up with the banter, and let me cook you breakfast after.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/carla-deangelo.jpg',
    ARRAY['/profiles/carla-deangelo-2.jpg', '/profiles/carla-deangelo-3.jpg'],
    146
),
(
    'tracy-holbrook',
    'Tracy Holbrook',
    41,
    'woman',
    'Postal Carrier',
    'Columbus, OH',
    'Walking ten miles a day in rain, snow, and July humidity keeps my calves solid and my patience legendary. Every neighborhood dog knows my footsteps, and I still love a Friday night patio beer and live bluegrass.',
    ARRAY[
        'Has strong opinions about poorly placed mailboxes and loose porch steps',
        'Asleep by 9:30 PM on weeknights because the 6 AM alarm is undefeated',
        'Keeps emergency dog biscuits in every jacket pocket she owns'
    ],
    ARRAY[
        'Rock-solid dependable, grounded, and zero drama',
        'Strong runner''s legs and endless stamina for weekend hikes',
        'Warm, easygoing laugh that makes every dive bar feel like home'
    ],
    'You should swipe right if:',
    'You love dogs, cold porch beers, and someone who actually shows up when she says she will.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/tracy-holbrook.jpg',
    ARRAY['/profiles/tracy-holbrook-2.jpg', '/profiles/tracy-holbrook-3.jpg'],
    147
),
(
    'valerie-fontaine',
    'Valerie Fontaine',
    45,
    'woman',
    'Art Gallery Director',
    'Santa Fe, NM',
    'Curating contemporary Southwest sculpture on Canyon Road by day, sipping dry mezcal under desert stars by night. I have an eye for bold lines, great lighting, and men who don''t flinch at strong opinions.',
    ARRAY[
        'Silently evaluates the framing of every poster in your apartment',
        'Will spend twenty minutes admiring how afternoon light hits an adobe wall',
        'Has zero tolerance for lukewarm wine or lukewarm effort'
    ],
    ARRAY[
        'Effortlessly chic, razor-sharp, and endlessly curious',
        'Gets you into every private exhibition opening and rooftop dinner in town',
        'Deeply passionate and surprisingly playful once the gallery doors lock'
    ],
    'My ideal Sunday looks like:',
    'Espresso on the portal, a long desert trail hike, and a slow bath followed by green chile enchiladas.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/valerie-fontaine.jpg',
    ARRAY['/profiles/valerie-fontaine-2.jpg', '/profiles/valerie-fontaine-3.jpg'],
    148
),
(
    'dolores-castellanos',
    'Dolores Castellanos',
    44,
    'woman',
    'Hair Salon Owner',
    'San Antonio, TX',
    'Running my own bustling six-chair salon for twelve years means I know all the best gossip in San Antonio and I keep it locked in a vault. Give me cumbia on the patio, cold micheladas, and a man who loves a woman with curves.',
    ARRAY[
        'Will reach out and fix your collar or stray hair without asking',
        'Her group chat with her stylists moves at 100 messages an hour',
        'Refuses to date anyone who uses 3-in-1 body wash'
    ],
    ARRAY[
        'Always smells amazing and makes everyone feel like a million bucks',
        'Generous, hilarious, and a fantastic slow-dancer in the kitchen',
        'Confident, affectionate, and fiercely proud of everything she built'
    ],
    'The quickest way to my heart:',
    'Good breakfast tacos on Saturday morning, strong hands for a shoulder rub, and making me laugh until I snort.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/dolores-castellanos.jpg',
    ARRAY['/profiles/dolores-castellanos-2.jpg', '/profiles/dolores-castellanos-3.jpg'],
    149
),
(
    'kimberly-ochoa',
    'Kimberly Ochoa',
    38,
    'woman',
    'International Flight Attendant',
    'San Diego, CA',
    'Tokyo on Tuesday, Lisbon on Friday, and back in North Park by Sunday for fish tacos and beach volleyball. I can pack a carry-on in seven minutes flat and I''ve got buddy passes for someone who knows how to be spontaneous.',
    ARRAY[
        'Will judge your airport boarding-group etiquette ruthlessly',
        'Can fall asleep upright in any chair within ninety seconds',
        'Her suitcase never fully leaves the hallway'
    ],
    ARRAY[
        'Knows the best hidden ramen bar and espresso spot in twenty countries',
        'Calm under pressure and effortlessly charming in every time zone',
        'Brings you duty-free snacks and turns layovers into mini vacations'
    ],
    'I''m looking for:',
    'Someone with an up-to-date passport, a sense of humor, and zero fear of a last-minute weekend in Oaxaca.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/kimberly-ochoa.jpg',
    ARRAY['/profiles/kimberly-ochoa-2.jpg', '/profiles/kimberly-ochoa-3.jpg'],
    150
),
(
    'sharon-belligan',
    'Sharon Belligan',
    48,
    'woman',
    'Bowling Alley Manager',
    'Milwaukee, WI',
    'Keeping twenty-four vintage wood lanes humming, league nights peaceful, and the cheese curds crispy since 2006. I still bowl a 195 average, I love a good Friday fish fry, and I''m way softer than my league-night voice.',
    ARRAY[
        'Will roast your bowling form before the third frame',
        'Knows every classic rock song from 1978 to 1994 by the opening drumbeat',
        'Refuses to leave any bar before winning at least one game of darts'
    ],
    ARRAY[
        'Zero pretense, huge heart, and the easiest person to spend a whole weekend with',
        'Makes the best brandy Old Fashioned in Wisconsin',
        'Confident, affectionate, and gives unforgettable hugs'
    ],
    'My most controversial opinion:',
    'Bumper bowling should be banned after age eight and supper clubs beat fine dining every time.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/sharon-belligan.jpg',
    ARRAY['/profiles/sharon-belligan-2.jpg', '/profiles/sharon-belligan-3.jpg'],
    151
),
(
    'meredith-ashby',
    'Meredith Ashby',
    46,
    'woman',
    'Yacht Charter Broker',
    'Newport, RI',
    'Matching discerning clients with 90-foot sailing yachts between Newport and St. Barths all year long. I know how to tie a bowline in the dark, spot a fake Rolex from ten paces, and make a killer Dark ''n'' Stormy on a rolling deck.',
    ARRAY[
        'Will quietly judge anyone who wears black-soled shoes on teak decking',
        'Checks wind forecasts before deciding what to wear to brunch',
        'Spoiled by good linens and fresh-shucked oysters'
    ],
    ARRAY[
        'Effortlessly poised, adventurous, and hilarious after two glasses of Sancerre',
        'Always knows the quietest anchorage for a sunset swim',
        'Financially independent and loves treating the right partner well'
    ],
    'You should swipe right if:',
    'You don''t get seasick, you pack light, and you''re comfortable with a woman who runs the room.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/meredith-ashby.jpg',
    ARRAY['/profiles/meredith-ashby-2.jpg', '/profiles/meredith-ashby-3.jpg'],
    152
),
(
    'anita-deshmukh',
    'Anita Deshmukh',
    40,
    'woman',
    'Veterinary Clinic Owner',
    'Raleigh, NC',
    'Built my own small-animal clinic from scratch and spend my days stitching up adventurous labradors and negotiating with spicy calico cats. Off the clock I''m cooking cardamom-spiced feasts, sipping bold syrah, and hunting for the best porch swing in North Carolina.',
    ARRAY[
        'Will interrupt any conversation to greet a dog walking past',
        'Her house has three rescue pets who definitely sleep on the bed',
        'Has zero patience for people who skip annual vet checkups'
    ],
    ARRAY[
        'Deeply compassionate, steady, and brilliantly funny under pressure',
        'Throws the warmest dinner parties you''ll ever attend',
        'Radiantly confident in her curves and loves slow, affectionate evenings'
    ],
    'The quickest way to my heart:',
    'Win over my senior rescue beagle, bring a good bottle of red, and stay for homemade chai in the morning.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/anita-deshmukh.jpg',
    ARRAY['/profiles/anita-deshmukh-2.jpg', '/profiles/anita-deshmukh-3.jpg'],
    153
),
(
    'denise-hawthorne',
    'Denise Hawthorne',
    42,
    'woman',
    'Municipal Court Judge',
    'Atlanta, GA',
    'I wear a black robe from 9 to 5 and keep a courtroom in order with a single eyebrow raise, so by Friday night I want live jazz, good bourbon, and a man who can make me laugh out loud. Sharp mind, soft heart, and unapologetic curves.',
    ARRAY[
        'Will instinctively cross-examine any sketchy story you tell',
        'Reads restaurant reviews like appellate briefs before booking a table',
        'Zero tolerance for lateness or half-baked excuses'
    ],
    ARRAY[
        'Commanding presence in public, deeply warm and playful in private',
        'Knows every hidden jazz lounge and soul-food gem in Atlanta',
        'Loyal, generous, and listens like you''re the only person in the room'
    ],
    'You should swipe right if:',
    'You aren''t intimidated by a woman with a gavel and you know your way around a Sunday brunch.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/denise-hawthorne.jpg',
    ARRAY['/profiles/denise-hawthorne-2.jpg', '/profiles/denise-hawthorne-3.jpg'],
    154
),
(
    'wendy-kemp',
    'Wendy Kemp',
    39,
    'woman',
    'Dental Hygienist',
    'Boise, ID',
    'Four days a week I''m charming nervous patients out of dental anxiety; the other three days I''m paddleboarding the Boise River, hot-spring hopping, and perfecting my smoked salmon dip. Yes, I will notice your smile first.',
    ARRAY[
        'Can tell within two seconds if you only flossed this morning',
        'Asks you questions right when you take a bite of food out of pure habit',
        'Refuses to camp without a genuinely good pillow'
    ],
    ARRAY[
        'Radiant smile, gentle hands, and genuinely easy to be around',
        'Loves early-morning trail runs followed by big pancake breakfasts',
        'Thoughtful, affectionate, and always up for a spontaneous road trip'
    ],
    'My simple pleasures:',
    'Steaming mountain hot springs in November, crisp honeycrisp apples, and laughing so hard we spill our drinks.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/wendy-kemp.jpg',
    ARRAY['/profiles/wendy-kemp-2.jpg', '/profiles/wendy-kemp-3.jpg'],
    155
),
(
    'cynthia-cruz',
    'Cynthia Cruz',
    47,
    'woman',
    'Luxury Consignment Shop Owner',
    'Coral Gables, FL',
    'Authenticating vintage Chanel jackets and Hermès silk scarves in my Coral Gables boutique all day, then kicking off my heels for cafecito and salsa music by night. I know the difference between flashy and timeless.',
    ARRAY[
        'Can spot a knockoff handbag from across a crowded hotel lobby',
        'Will gently overhaul your closet by month three',
        'Drinks espresso at 8 PM and still sleeps like a baby'
    ],
    ARRAY[
        'Impeccable taste, warm Cuban hospitality, and killer dance-floor energy',
        'Self-made businesswoman who loves celebrating life''s wins',
        'Magnetic, flirty, and makes every date feel like an occasion'
    ],
    'The way to win me over is:',
    'Show up smelling incredible, order boldly, and spin me around the floor when the band plays.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/cynthia-cruz.jpg',
    ARRAY['/profiles/cynthia-cruz-2.jpg', '/profiles/cynthia-cruz-3.jpg'],
    156
),
(
    'rebecca-stroud',
    'Rebecca Stroud',
    37,
    'woman',
    'Funeral Director',
    'Savannah, GA',
    'Yes, I really am a funeral director, and no, I don''t live in a haunted mansion—just a sunny historic cottage with too many ferns and a killer vinyl collection. My job taught me life is way too short for boring dates or bad bourbon.',
    ARRAY[
        'Dark sense of humor that occasionally catches strangers off guard',
        'Owns nineteen black dresses and insists they are all completely different',
        'Will remind you to update your beneficiary over tacos'
    ],
    ARRAY[
        'Unshakably calm, deeply empathetic, and cherishes every good moment',
        'Loves midnight ghost-tour walks, porch swings, and slow Southern summers',
        'Soft, curvy, witty, and surprisingly romantic'
    ],
    'My most controversial opinion:',
    'Cemeteries are the most peaceful parks in Savannah, and nobody appreciates a good velvet couch anymore.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/rebecca-stroud.jpg',
    ARRAY['/profiles/rebecca-stroud-2.jpg', '/profiles/rebecca-stroud-3.jpg'],
    157
),
(
    'christine-choi',
    'Christine Choi',
    39,
    'woman',
    'Symphony Violinist',
    'Boston, MA',
    'First-violin section by night, marathon runner along the Charles River by morning. I spend all day making 200-year-old wood sing, so offstage I''m equally happy with dive-bar dumplings, dry martinis, and unapologetic 90s R&B.',
    ARRAY[
        'Unconsciously taps complex 5/4 rhythms on your arm during movies',
        'Her practice schedule around concert week is sacred',
        'Will quietly wince if someone sings off-key at karaoke'
    ],
    ARRAY[
        'Intensely focused, graceful, and has the softest, most expressive hands',
        'Always has two comp tickets for the best seats in Symphony Hall',
        'Dry, deadpan sense of humor that sneaks up on you'
    ],
    'I''m looking for:',
    'Someone curious, warm, and willing to split late-night spicy pork buns after a 10 PM rehearsal.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/christine-choi.jpg',
    ARRAY['/profiles/christine-choi-2.jpg', '/profiles/christine-choi-3.jpg'],
    158
),
(
    'donna-mancuso',
    'Donna Mancuso',
    49,
    'woman',
    'Family Liquor Store Owner',
    'Providence, RI',
    'Took over my dad''s Federal Hill wine and spirits shop fifteen years ago and turned it into the best small-batch bourbon and Italian red spot in Rhode Island. I know my grapes, I love my curves, and I don''t suffer fools.',
    ARRAY[
        'Will immediately steer you away from overpriced celebrity tequila',
        'Speaks with her hands at full volume when she gets excited',
        'Her Sunday pasta sauce takes six hours and you are not allowed to rush it'
    ],
    ARRAY[
        'Always shows up to dinner with a $28 bottle that tastes like $120',
        'Big-hearted, street-smart, and fiercely loyal to her people',
        'Warm, earthy, and loves a slow night by the fire pit'
    ],
    'The quickest way to my heart:',
    'Good conversation, zero pretension, and bringing fresh crusty bread from the bakery.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/donna-mancuso.jpg',
    ARRAY['/profiles/donna-mancuso-2.jpg', '/profiles/donna-mancuso-3.jpg'],
    159
),
(
    'stephanie-wagner',
    'Stephanie Wagner',
    44,
    'woman',
    'Country Club Tennis Director',
    'Palm Beach, FL',
    'Former D1 player now running twelve Har-Tru clay courts and keeping Palm Beach socialites humble with my slice serve. Sun-baked, fiercely competitive on the court, and surprisingly laid-back with a cold Paloma by the pool.',
    ARRAY[
        'Will not let you win a single set out of politeness',
        'Permanent watch-band tan line from April through November',
        'Gets unreasonably competitive over backyard cornhole too'
    ],
    ARRAY[
        'Athletic, sun-kissed, and radiating boundless energy',
        'Direct communicator who never plays passive-aggressive games',
        'Loves long coastal bike rides and spontaneous weekend trips to the Keys'
    ],
    'You should swipe right if:',
    'You can return a 90-mph serve—or laugh gracefully while picking up balls.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/stephanie-wagner.jpg',
    ARRAY['/profiles/stephanie-wagner-2.jpg', '/profiles/stephanie-wagner-3.jpg'],
    160
),
(
    'melissa-pritchard',
    'Melissa Pritchard',
    41,
    'woman',
    'Boutique B&B Innkeeper',
    'Bar Harbor, ME',
    'Restored a 1904 coastal Victorian inn overlooking Frenchman Bay where I bake wild blueberry scones at dawn and pour crisp pinot gris on the veranda by five. Looking for someone who loves ocean air, flannel mornings, and a curvy woman who knows how to host.',
    ARRAY[
        'Automatically folds hotel towels and fluffs pillows everywhere she goes',
        'Has strong opinions about thread counts and maple syrup grades',
        'Her busiest season is July through October, so winter is for running away together'
    ],
    ARRAY[
        'Turns every ordinary weekend into a cozy five-star retreat',
        'Warm, nurturing, and has a mischievous streak once the guests go to bed',
        'Makes the best lobster rolls and apple crisp on Mount Desert Island'
    ],
    'My ideal Sunday looks like:',
    'Coffee in oversized robes overlooking the harbor, a brisk Acadia trail walk, and oysters by the fireplace.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/melissa-pritchard.jpg',
    ARRAY['/profiles/melissa-pritchard-2.jpg', '/profiles/melissa-pritchard-3.jpg'],
    161
),
(
    'farah-khoury',
    'Farah Khoury',
    38,
    'woman',
    'Estate Auctioneer',
    'Pasadena, CA',
    'Appraising mid-century furniture, rare watches, and eccentric Beverly Hills estates by day—and commanding a packed auction room with a smile. I love a good backstory, bold cardamom coffee, and men who know what they want.',
    ARRAY[
        'Instantly flips over your ceramic mug to check the maker''s mark',
        'Can negotiate a deal faster than you can read the menu',
        'Her living room looks like an Architectural Digest time capsule'
    ],
    ARRAY[
        'Quick-witted, cultured, and endlessly fascinating to talk to',
        'Turns flea-market Sundays into treasure hunts',
        'Warm, sensual, and loves cooking Levantine feasts for two'
    ],
    'The way to win me over is:',
    'Be sharp, bring an appetite for grilled lamb and pomegranate salad, and hold your own in banter.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/farah-khoury.jpg',
    ARRAY['/profiles/farah-khoury-2.jpg', '/profiles/farah-khoury-3.jpg'],
    162
),
(
    'angela-novotny',
    'Angela Novotny',
    45,
    'woman',
    'City Bus Driver',
    'Pittsburgh, PA',
    'Piloting a 40-foot coach over Pittsburgh bridges in snowstorms without spilling my thermos, so trust me, I can handle whatever chaos you bring. Big heart, thick thighs, killer pierogies, and a laugh you can hear from the porch.',
    ARRAY[
        'Will backseat-drive your parallel parking with brutal honesty',
        'Knows every shortcut in Allegheny County and will argue about routes',
        'Strictly loyal to black-and-gold sports teams on Sundays'
    ],
    ARRAY[
        'Unflappable, fiercely protective, and the most down-to-earth woman you''ll meet',
        'Makes homemade pierogies and stuffed cabbage from her grandmother''s recipe',
        'Warm, tactile, and loves slow dancing to classic soul in the living room'
    ],
    'You should swipe right if:',
    'You appreciate a woman with a steady hand, a dirty laugh, and zero patience for phonies.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/angela-novotny.jpg',
    ARRAY['/profiles/angela-novotny-2.jpg', '/profiles/angela-novotny-3.jpg'],
    163
),
(
    'lorraine-bouchard',
    'Lorraine Bouchard',
    46,
    'woman',
    'Private Yacht Chef',
    'Fort Lauderdale, FL',
    'Cooking seven-course Mediterranean tasting menus in a galley the size of a walk-in closet between the Bahamas and the Amalfi Coast. Between charters I''m barefoot in Fort Lauderdale, hitting sunrise swims and craving simple tacos I didn''t have to plate.',
    ARRAY[
        'Will quietly sharpen every dull knife in your kitchen on our second date',
        'Disappears to the Mediterranean for six weeks every summer',
        'Has zero patience for soggy pasta or lukewarm butter'
    ],
    ARRAY[
        'Will cook you the best meal of your life in a t-shirt and bare feet',
        'Adventurous, sun-bronzed, and thrives on spontaneity',
        'Knows every hidden beach bar from Nassau to Capri'
    ],
    'The quickest way to my heart:',
    'Pour me a crisp rosé, put on French indie music, and let me relax while you grill.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/lorraine-bouchard.jpg',
    ARRAY['/profiles/lorraine-bouchard-2.jpg', '/profiles/lorraine-bouchard-3.jpg'],
    164
),
(
    'michelle-lin',
    'Michelle Lin',
    42,
    'woman',
    'Commercial Real Estate Appraiser',
    'Bellevue, WA',
    'Valuing Pacific Northwest skyscrapers and historic brick warehouses by day, rowing single sculls on Lake Washington at dawn. Analytical brain, dry wit, and a soft spot for rainy-day ramen and spontaneous weekend flights to Palm Springs.',
    ARRAY[
        'Can estimate the square footage and cap rate of any building we walk into',
        'Reads lease agreements and restaurant menus with the same laser focus',
        'Her calendar is color-coded down to the half-hour'
    ],
    ARRAY[
        'Financially savvy, fiercely independent, and zero-BS communicator',
        'Athletic rower''s posture and always down for outdoor adventures',
        'Warm, affectionate, and loves turning off her phone for a full weekend'
    ],
    'I''m looking for:',
    'A sharp, grounded partner who can debate architecture over cocktails and beat me at Scrabble.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/michelle-lin.jpg',
    ARRAY['/profiles/michelle-lin-2.jpg', '/profiles/michelle-lin-3.jpg'],
    165
),
(
    'patricia-mcguire',
    'Patricia McGuire',
    48,
    'woman',
    'High School Drama Teacher',
    'Minneapolis, MN',
    'Directing chaotic teenagers through Shakespeare and Sondheim for twenty years has given me infinite patience, a killer projecting voice, and an unshakable love for Friday night wine and live theater. Curvy, theatrical in the best way, and always up for a late-night diner debate.',
    ARRAY[
        'Will mentally re-block the staging of any movie we watch together',
        'Owns an alarming number of velvet scarves and vintage brooches',
        'Gets teary-eyed at genuinely good live performances'
    ],
    ARRAY[
        'Warm, expressive, and the best storyteller at every dinner table',
        'Deeply empathetic and makes everyone around her feel seen',
        'Loves cozy winter fires, bold red wine, and affectionate lazy Sundays'
    ],
    'My simple pleasures:',
    'Opening-night applause, a steaming bowl of pho in January, and a partner who loves to laugh.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/patricia-mcguire.jpg',
    ARRAY['/profiles/patricia-mcguire-2.jpg', '/profiles/patricia-mcguire-3.jpg'],
    166
),
(
    'sandra-delacruz',
    'Sandra DeLaCruz',
    40,
    'woman',
    'Casino Pit Boss',
    'Las Vegas, NV',
    'Running high-limit blackjack pits on the Strip means I can read a bluff in three seconds flat and keep my cool when the stakes get loud. Off the floor I''m all about Red Rock hikes, midnight tacos, and a man who isn''t afraid of a confident curvy woman.',
    ARRAY[
        'Her poker face is undefeated—good luck guessing if she''s teasing you',
        'Works swing shifts, so 1 AM breakfast is completely normal to her',
        'Zero patience for bad tippers or sloppy braggarts'
    ],
    ARRAY[
        'Fiercely sharp, magnetic, and knows every secret off-Strip restaurant in Vegas',
        'Loyal to the bone once you earn her trust',
        'Playful, sultry, and loves spoiling her person on days off'
    ],
    'The way to win me over is:',
    'Don''t try to impress me with flash—just be real, be funny, and bring good energy.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/sandra-delacruz.jpg',
    ARRAY['/profiles/sandra-delacruz-2.jpg', '/profiles/sandra-delacruz-3.jpg'],
    167
),
(
    'julie-whitmore',
    'Julie Whitmore',
    37,
    'woman',
    'Wedding Venue Owner',
    'Charleston, SC',
    'Turned a historic Lowcountry waterfront estate into Charleston''s favorite wedding venue, so I''ve mastered the art of keeping chaos invisible while everyone dances under string lights. Sunday through Thursday I''m barefoot on Sullivan''s Island with a chilled Sauvignon Blanc.',
    ARRAY[
        'Can silently spot a crooked centerpiece from fifty yards away',
        'Saturdays from April to November are basically spoken for',
        'Will judge any open bar that runs out of limes'
    ],
    ARRAY[
        'Graceful, warm, and radiates effortless Southern charm',
        'Knows how to throw an unforgettable dinner party with zero stress',
        'Sun-kissed, active, and genuinely loves celebrating love'
    ],
    'You should swipe right if:',
    'You love beach walks at sunset, good oysters, and a woman who can run a 200-guest event without breaking a sweat.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/julie-whitmore.jpg',
    ARRAY['/profiles/julie-whitmore-2.jpg', '/profiles/julie-whitmore-3.jpg'],
    168
),
(
    'barbara-fischer',
    'Barbara Fischer',
    49,
    'woman',
    'Antique Dealer',
    'Hudson, NY',
    'Hunting French farmhouse tables, 19th-century oil paintings, and rare silver across New England barns for my Warren Street shop. I love crisp Hudson Valley autumns, dry martinis, long trail walks, and men who improve with age.',
    ARRAY[
        'Will pull the car over immediately if she spots a promising estate sale sign',
        'Has zero interest in flat-pack furniture',
        'Appreciates silence and good conversation in equal measure'
    ],
    ARRAY[
        'Cultured, grounded, and effortlessly elegant in worn jeans or cashmere',
        'Knows every hidden farm stand, orchard, and tavern in upstate New York',
        'Warm, witty, and deeply attentive to the person across the table'
    ],
    'My ideal Sunday looks like:',
    'Morning estate-sale coffee, a brisk hike in the Catskills, and roast chicken with a bold Burgundy by the fire.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/barbara-fischer.jpg',
    ARRAY['/profiles/barbara-fischer-2.jpg', '/profiles/barbara-fischer-3.jpg'],
    169
),
(
    'tina-morrissey',
    'Tina Morrissey',
    43,
    'woman',
    'Dog Kennel & Boarding Owner',
    'Bend, OR',
    'Running five fenced acres of pure canine joy outside Bend means I''m always slightly covered in golden retriever fluff and always in a good mood. Off-duty I''m floating the Deschutes River, grilling tri-tip, and drinking crisp Oregon pale ales.',
    ARRAY[
        'Remembers your dog''s name and birthday faster than yours',
        'Her Subaru permanently smells faintly of wet pine and tennis balls',
        'Refuses to date anyone who isn''t an enthusiastic dog person'
    ],
    ARRAY[
        'Big-hearted, outdoorsy, and zero ego',
        'Radiantly comfortable in her own curvy skin',
        'Best camp-fire cook and road-trip copilot in Central Oregon'
    ],
    'The quickest way to my heart:',
    'Show up in flannel, love dogs, and be ready for a spontaneous lake day.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/tina-morrissey.jpg',
    ARRAY['/profiles/tina-morrissey-2.jpg', '/profiles/tina-morrissey-3.jpg'],
    170
),
(
    'katherine-langley',
    'Katherine Langley',
    45,
    'woman',
    'Spa Director',
    'Napa, CA',
    'Overseeing a luxury vineyard wellness retreat in Calistoga means I spend my days surrounded by eucalyptus steam, mineral pools, and stressed executives—so by 6 PM I want great Cabernet, wood-fired pizza, and genuine laughter.',
    ARRAY[
        'Silently evaluates the ambiance and scent of every hotel lobby we enter',
        'Will insist you drink more water and stretch your hamstrings',
        'Spoiled by plush robes and heated bathroom floors'
    ],
    ARRAY[
        'Calm, radiant, and smells faintly of cedarwood and neroli',
        'Knows every boutique family winery in Napa and Sonoma',
        'Deeply sensual, present, and makes slow weekends unforgettable'
    ],
    'I''m looking for:',
    'Someone grounded, curious, and down for mineral hot springs followed by late-night tacos in St. Helena.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/katherine-langley.jpg',
    ARRAY['/profiles/katherine-langley-2.jpg', '/profiles/katherine-langley-3.jpg'],
    171
),
(
    'debra-hollingsworth',
    'Debra Hollingsworth',
    47,
    'woman',
    'Theater Wardrobe Supervisor',
    'Chicago, IL',
    'Executing thirty-second backstage quick-changes for touring Broadway shows in the Loop means nothing rattles me. Offstage I''m hunting vintage fabric markets, debating deep-dish vs. tavern-style pizza, and soaking up every minute of Chicago summer.',
    ARRAY[
        'Always has safety pins and double-sided tape in her purse',
        'Will quietly judge the tailoring of every suit on the red carpet',
        'Works theater hours, so late-night post-show cocktails are her sweet spot'
    ],
    ARRAY[
        'Hilarious, endlessly resourceful, and has the best backstage stories in Chicago',
        'Warm, curvy, and unapologetically stylish',
        'Makes you feel effortlessly looked after without ever hovering'
    ],
    'My most controversial opinion:',
    'Tavern-style thin crust beats deep-dish ten times out of ten, and good tailoring beats expensive labels.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/debra-hollingsworth.jpg',
    ARRAY['/profiles/debra-hollingsworth-2.jpg', '/profiles/debra-hollingsworth-3.jpg'],
    172
),
(
    'lindsay-bell',
    'Lindsay Bell',
    39,
    'woman',
    'Artisanal Bagel Shop Owner',
    'Brooklyn, NY',
    'Hand-rolling, kettle-boiling, and baking 1,200 sourdough bagels every morning in Carroll Gardens—so yes, I''m up before the sun and yes, my scallion cream cheese will ruin you for anywhere else. Quick wit, soft curves, and strong arms from lifting 50-pound flour sacks.',
    ARRAY[
        'Takes personally any claim that bagels outside New York are ''basically the same''',
        'Naps aggressively at 3 PM on Saturdays',
        'Her jeans always have a faint dusting of sesame seeds'
    ],
    ARRAY[
        'Brings you warm-from-the-oven everything bagels and lox in bed',
        'Warm, hilarious, and knows every great neighborhood bar in Brooklyn',
        'Confident, affectionate, and deeply passionate about craft'
    ],
    'The way to win me over is:',
    'Know your exact bagel order without hesitating and love a long afternoon walk through Prospect Park.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/lindsay-bell.jpg',
    ARRAY['/profiles/lindsay-bell-2.jpg', '/profiles/lindsay-bell-3.jpg'],
    173
),
(
    'jennifer-prescott',
    'Jennifer Prescott',
    41,
    'woman',
    'Travel Agency Founder',
    'Denver, CO',
    'Built a bespoke adventure-travel agency designing Patagonia treks, Moroccan desert camps, and Alpine ski weeks for people who hate tourist traps. Between trips I''m trail-running the Flatirons, skiing powder days, and hunting Denver''s best mezcaleria.',
    ARRAY[
        'Refuses to stay at generic chain hotels when a killer boutique riad exists',
        'Her passport needs extra pages every three years',
        'Will plan an itinerary so good you''ll never want to travel alone again'
    ],
    ARRAY[
        'Worldly, athletic, and effortlessly fun under any travel delay',
        'Knows how to get upgraded on every flight and seated at every impossible restaurant',
        'Generous, adventurous, and loves both five-star lodges and dusty mountain huts'
    ],
    'You should swipe right if:',
    'You''re equally happy in hiking boots in Patagonia or dressed up for late-night tapas in Madrid.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/jennifer-prescott.jpg',
    ARRAY['/profiles/jennifer-prescott-2.jpg', '/profiles/jennifer-prescott-3.jpg'],
    174
),
(
    'martha-hendricks',
    'Martha Hendricks',
    43,
    'woman',
    'Farm-to-Table Orchard Innkeeper',
    'Traverse City, MI',
    'Running a twelve-acre tart cherry and heirloom apple orchard with a six-room farmhouse inn on Old Mission Peninsula. I press my own hard cider, host long candlelit orchard dinners, and believe every good romance starts with warm pie and lake air.',
    ARRAY[
        'Gets deeply emotional about late-May frost warnings',
        'Her kitchen counter is permanently covered in mason jars and fresh herbs',
        'Will put you to work picking honeycrisps if you visit in October'
    ],
    ARRAY[
        'Warm, grounded, and radiates effortless Michigan hospitality',
        'Makes the best cherry galette and dry hard cider in the Midwest',
        'Soft, curvy, affectionate, and loves slow starlit nights on the porch'
    ],
    'My simple pleasures:',
    'Crisp orchard mornings, wood-fired sourdough, and watching the sunset turn Grand Traverse Bay pink.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M58 80 Q100 28 142 80 Q144 134 124 148 Q100 132 76 148 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/martha-hendricks.jpg',
    ARRAY['/profiles/martha-hendricks-2.jpg', '/profiles/martha-hendricks-3.jpg'],
    175
),
(
    'ray-castellano',
    'Ray Castellano',
    44,
    'man',
    'Neighborhood Dive Bar Owner',
    'Pittsburgh, PA',
    'Running a wood-paneled corner tavern in Bloomfield where the jukebox still takes quarters and nobody gets charged twelve bucks for a well whiskey. Loud laugh, heavy pour, and a soft spot for stray dogs and late-night pierogies.',
    ARRAY[
        'Knows every regular''s divorce story by heart and will accidentally tell you three before appetizers',
        'Keeps a baseball bat behind the register that he insists is purely decorative',
        'Considers 2:30 AM an early night'
    ],
    ARRAY[
        'Walks every woman to her car at closing time without making a big deal out of it',
        'Makes a killer hangover skillet with crispy potatoes and sharp provolone',
        'Fiercely loyal—once you''re in his corner, you''re set for life'
    ],
    'The quickest way to my heart is:',
    'Beating me at a game of eight-ball on my own felt and letting me buy the next round.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/ray-castellano.jpg',
    ARRAY['/profiles/ray-castellano-2.jpg', '/profiles/ray-castellano-3.jpg'],
    176
),
(
    'garrett-holcomb',
    'Garrett Holcomb',
    41,
    'man',
    'Freight Train Conductor',
    'Omaha, NE',
    'Hauling intermodal freight across the Great Plains on long midnight runs and spending my off-days fixing up a 1978 pickup in the garage. Quiet until you get me talking, steady under pressure, and weirdly good at baking peach cobbler.',
    ARRAY[
        'Can identify a diesel locomotive engine model from half a mile away by sound alone',
        'Sleeps like the dead during the day after a twelve-hour rail haul',
        'Owns zero dress shirts that don''t have pearl snaps'
    ],
    ARRAY[
        'Shows up ten minutes early to everything and never flakes',
        'Strong, calloused hands that can fix your leaky sink and rub your shoulders after',
        'Brings back weird roadside bakery pies from small towns along his route'
    ],
    'My simple pleasures:',
    'Coffee on the tailgate at sunrise, a clean highway, and someone stealing my hoodie the second it gets chilly.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/garrett-holcomb.jpg',
    ARRAY['/profiles/garrett-holcomb-2.jpg', '/profiles/garrett-holcomb-3.jpg'],
    177
),
(
    'vincent-deluca',
    'Vincent Deluca',
    48,
    'man',
    'Vineyard Proprietor',
    'Sonoma, CA',
    'Third-generation hillside grower turning dry-farmed Pinot Noir grapes into something worth opening on a Tuesday. I split my time between driving a dusty tractor at dawn and hosting candlelit six-course dinners under the olive trees.',
    ARRAY[
        'Will quietly judge you for putting ice cubes in a crisp white wine',
        'Talks about soil drainage and morning fog with genuine romantic longing',
        'Has an opinion about the exact temperature of your kitchen butter'
    ],
    ARRAY[
        'Cooks handmade tagliatelle from scratch while pouring you the cellar reserve',
        'Calm, unhurried presence that makes a whole weekend feel like a mini-vacation',
        'Actually listens when you talk and remembers tiny details months later'
    ],
    'What I''m looking for:',
    'Someone who likes barefoot sunset walks through the vines just as much as dressing up for a late dinner in the city.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/vincent-deluca.jpg',
    ARRAY['/profiles/vincent-deluca-2.jpg', '/profiles/vincent-deluca-3.jpg'],
    178
),
(
    'darnell-pruitt',
    'Darnell Pruitt',
    43,
    'man',
    'High School Football Coach',
    'Columbus, OH',
    'Varsity head coach and AP Government teacher who still runs wind sprints with the linebackers just to keep them humble. Big voice on Friday nights, big softie on Sunday mornings with a stack of buttermilk pancakes and old-school R&B.',
    ARRAY[
        'Automatically slips into halftime-speech cadence when giving simple driving directions',
        'Rewatches game film on his iPad during dinner if you don''t confiscate it',
        'Owns forty pairs of pristine white sneakers and refuses to wear them in the rain'
    ],
    ARRAY[
        'Rock-solid protector energy paired with genuine emotional maturity',
        'Mentors half the neighborhood and still makes time to cook you dinner from scratch',
        'Gives the kind of deep, warm bear hug that resets your whole nervous system'
    ],
    'The way to win me over:',
    'Be competitive at spades, laugh at my terrible dad jokes, and let me spoil you after a long week.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/darnell-pruitt.jpg',
    ARRAY['/profiles/darnell-pruitt-2.jpg', '/profiles/darnell-pruitt-3.jpg'],
    179
),
(
    'marty-goldstein',
    'Marty Goldstein',
    46,
    'man',
    'Pawn Shop Owner',
    'Las Vegas, NV',
    'Second-generation Vegas pawnbroker who has appraised everything from 1960s Gibson guitars to championship rodeo buckles. I''ve seen every hustle in Clark County, which means I spot real gold the second it walks through the door.',
    ARRAY[
        'Haggles out of pure muscle memory even at farmers markets',
        'Keeps a jeweler''s loupe in his jacket pocket at all times',
        'Has a weirdly encyclopedic knowledge of vintage Rolex serial numbers'
    ],
    ARRAY[
        'Zero pretense, razor-sharp wit, and endless unbelievable stories over dinner',
        'Generous tipper who knows every old-school steakhouse maitre d'' in town',
        'Actually makes you feel cherished and laughs loudly at all your jokes'
    ],
    'Best perk of dating me:',
    'I can spot a fake diamond from across a dimly lit room and I always know where to get the best pastrami at midnight.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/marty-goldstein.jpg',
    ARRAY['/profiles/marty-goldstein-2.jpg', '/profiles/marty-goldstein-3.jpg'],
    180
),
(
    'travis-lindstrom',
    'Travis Lindstrom',
    39,
    'man',
    'Commercial Crab Boat Captain',
    'Astoria, OR',
    'Running a 58-foot steel Dungeness crabber out of the Columbia River bar all winter and rebuilding wooden skiffs in the summer. Saltwater in my beard, woodstove always roaring at home, and fresh butter-poached crab whenever you come over.',
    ARRAY[
        'Checks marine swell buoys on his phone before checking his text messages',
        'Owns seven identical heavyweight wool sweaters and one reluctant suit',
        'Disappears offshore for five days at a time when the season opens'
    ],
    ARRAY[
        'Unshakeable calm in a crisis—literally nothing rattles him',
        'Brings home the freshest seafood on the Oregon coast and actually knows how to cook it',
        'Deeply appreciative of quiet mornings, warm sheets, and good company'
    ],
    'My ideal Sunday:',
    'Rain drumming on the tin roof, strong black coffee, a roaring fire, and nowhere either of us has to be.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/travis-lindstrom.jpg',
    ARRAY['/profiles/travis-lindstrom-2.jpg', '/profiles/travis-lindstrom-3.jpg'],
    181
),
(
    'spencer-langston',
    'Spencer Langston',
    45,
    'man',
    'Yacht Broker',
    'Fort Lauderdale, FL',
    'Matching 90-foot Italian motor yachts with guys who think they can dock them solo, then sneaking off to the Bahamas on my own 38-foot center console every chance I get. Sun-bleached, well-traveled, and always packing an extra linen shirt.',
    ARRAY[
        'Calls every dockside restaurant ''a quick run by tender''',
        'Has a suspiciously effortless tan twelve months out of the year',
        'Gets genuinely annoyed when someone wears black-soled shoes on teak decking'
    ],
    ARRAY[
        'Spontaneous weekend trips to Bimini with zero stress and everything already planned',
        'Effortlessly charming with your parents and your wildest friends alike',
        'Knows how to mix a razor-sharp dark and stormy while steering with one knee'
    ],
    'Don''t be surprised if I:',
    'Text you on a Thursday afternoon asking if your passport is handy and if you like grilled mahi-mahi.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/spencer-langston.jpg',
    ARRAY['/profiles/spencer-langston-2.jpg', '/profiles/spencer-langston-3.jpg'],
    182
),
(
    'javier-orozco',
    'Javier Orozco',
    42,
    'man',
    'Casino Floor Manager',
    'Reno, NV',
    'Keeping the blackjack pits calm, the high-rollers happy, and the dealers laughing on the swing shift in downtown Reno. Smooth under pressure, sharp dresser at work, and happiest in sweatpants making green-chile enchiladas on my days off.',
    ARRAY[
        'Can read a poker face in three seconds flat—don''t bother trying to hide a surprise party',
        'Works late nights and eats dinner at 11:30 PM like it''s totally normal',
        'Has a lucky silver money clip he refuses to leave the house without'
    ],
    ARRAY[
        'Impossibly smooth, attentive host who treats a Tuesday night like VIP service',
        'Unflappable demeanor—never raises his voice, always has a warm solution',
        'Knows every hidden Lake Tahoe cove for quiet afternoon escapes'
    ],
    'My biggest strength:',
    'De-escalating chaos with one raised eyebrow and making the best carnitas in northern Nevada.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/javier-orozco.jpg',
    ARRAY['/profiles/javier-orozco-2.jpg', '/profiles/javier-orozco-3.jpg'],
    183
),
(
    'kevin-mcgrath',
    'Kevin McGrath',
    38,
    'man',
    'Parcel Delivery Route Driver',
    'Cleveland, OH',
    'Walking twelve miles a day delivering boxes to every porch on the West Side, which explains the calves and the fact that every golden retriever on my route thinks I''m their best friend. Down-to-earth, early riser, and undefeated at backyard cornhole.',
    ARRAY[
        'Always carries milk-bone dog biscuits in his shorts pockets even on dates',
        'Refuses to make left-hand turns across busy traffic on principle',
        'Goes to bed at 9:45 PM sharp on weeknights'
    ],
    ARRAY[
        'Can hoist a 75-pound couch up three flights of stairs without breaking a sweat',
        'Remembers your coffee order, your mom''s birthday, and your dog''s favorite toy',
        'Zero drama, quick wit, and genuinely thrilled just to be hanging out with you'
    ],
    'I''ll brag about you to my friends if:',
    'You love dive-bar wings, Lake Erie sunsets, and singing along badly to 90s rock in the car.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/kevin-mcgrath.jpg',
    ARRAY['/profiles/kevin-mcgrath-2.jpg', '/profiles/kevin-mcgrath-3.jpg'],
    184
),
(
    'alistair-reid',
    'Alistair Reid',
    49,
    'man',
    'Boutique Distillery Investor',
    'Lexington, KY',
    'Backing small-batch Kentucky bourbon makers and restoring an 1890s limestone farmhouse just outside horse country. I love old oak barrels, slow conversations on a wraparound porch, and a woman who can hold her own at a lively dinner table.',
    ARRAY[
        'Will spend twenty minutes explaining the difference between char level three and char level four',
        'Owns three bespoke tweed jackets and wears them even when it''s seventy degrees',
        'Prefers handwritten thank-you notes and still reads a physical Sunday paper'
    ],
    ARRAY[
        'Old-school gentleman who opens doors, plans thoughtful weekends, and never rushes you',
        'Warm, booming laugh and a cellar full of bottles you literally cannot buy in stores',
        'Deeply generous and grounded—wealthy without ever flashing it'
    ],
    'My ideal evening:',
    'Two fingers of single-barrel rye, a crackling fire pit, and a conversation that goes way past midnight.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/alistair-reid.jpg',
    ARRAY['/profiles/alistair-reid-2.jpg', '/profiles/alistair-reid-3.jpg'],
    185
),
(
    'tony-pellegrini',
    'Tony Pellegrini',
    47,
    'man',
    'Independent Car Dealership Owner',
    'Tampa, FL',
    'Built a family-run pre-owned lot from six beaters to eighty cherry rides with zero sleazy finance-office games. Big personality, freshly waxed convertible in the driveway, and a Sunday red sauce that takes six hours and three glasses of Chianti.',
    ARRAY[
        'Talks with his hands so enthusiastically you should protect your wine glass',
        'Will inspect your brake pads and tire tread within ten minutes of meeting you',
        'Calls everybody ''pal'' or ''sweetheart'' without even realizing it'
    ],
    ARRAY[
        'Will make sure you never overpay for a car or a mechanic ever again',
        'Infectiously upbeat, affectionate, and genuinely proud to show you off',
        'Throws the best backyard cookouts in Tampa Bay with live music and endless food'
    ],
    'The key to a great first date:',
    'Good seafood on the water, zero awkward silence, and laughing so hard we forget to check our phones.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/tony-pellegrini.jpg',
    ARRAY['/profiles/tony-pellegrini-2.jpg', '/profiles/tony-pellegrini-3.jpg'],
    186
),
(
    'derek-yamashita',
    'Derek Yamashita',
    40,
    'man',
    'Municipal Parks Director',
    'Tacoma, WA',
    'Overseeing 3,000 acres of coastal trails, old-growth cedar groves, and waterfront parks for the city. Half policy nerd, half trail runner—equally comfortable presenting to city council or hauling fallen timber off a switchback after a windstorm.',
    ARRAY[
        'Points out invasive Himalayan blackberry patches during romantic walks',
        'Gets genuinely fired up about native pollinator meadows and bench placement',
        'Owns five different Gore-Tex rain shells in subtly different shades of green'
    ],
    ARRAY[
        'Calm, civic-minded, and fiercely devoted to making his corner of the world better',
        'Knows every hidden Puget Sound sunset viewpoint with zero crowds',
        'Patient listener with dry humor and killer homemade teriyaki salmon'
    ],
    'My weekend uniform:',
    'Flannel, trail runners, a thermos of pour-over coffee, and an unplanned detour to the ferry dock.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/derek-yamashita.jpg',
    ARRAY['/profiles/derek-yamashita-2.jpg', '/profiles/derek-yamashita-3.jpg'],
    187
),
(
    'cedric-booker',
    'Cedric Booker',
    45,
    'man',
    'Barbecue Food-Cart Vendor',
    'Memphis, TN',
    'Up at 4 AM feeding hickory logs into an offset smoker so Midtown has dry-rub ribs and smoky pulled pork by lunchtime. My clothes smell like oak smoke, my playlist is pure Stax soul, and nobody leaves my porch hungry.',
    ARRAY[
        'Will politely end the conversation if you suggest boiling ribs first',
        'Guards his dry-rub spice ratio like a federal state secret',
        'Falls asleep during movies after 9:30 PM because his alarm goes off before dawn'
    ],
    ARRAY[
        'Deep, soulful warmth that makes everyone within ten feet feel right at home',
        'Cooks like an angel and treats feeding the people he loves as a sacred act',
        'Soft-spoken, funny, and gives world-class hugs'
    ],
    'You should swipe right if:',
    'You don''t mind getting barbecue sauce on your fingers and slow-dancing in the kitchen to Al Green.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#6b3e26"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/cedric-booker.jpg',
    ARRAY['/profiles/cedric-booker-2.jpg', '/profiles/cedric-booker-3.jpg'],
    188
),
(
    'farid-khoury',
    'Farid Khoury',
    43,
    'man',
    'Luxury Watch Dealer',
    'Miami, FL',
    'Sourcing rare vintage Swiss chronographs for collectors from Zurich to Brickell. I appreciate mechanical precision, strong cardamom coffee, and late-night dinners where nobody looks at the time—ironically enough.',
    ARRAY[
        'Automatically glances at everyone''s wrist within three seconds of shaking hands',
        'Has strong opinions about dress-shirt cuff width',
        'Takes ten minutes to pick the exact right cologne for the weather'
    ],
    ARRAY[
        'Impeccable taste, fluent in three languages, and plans unforgettable dates',
        'Warm Lebanese hospitality—will insist on feeding you until you can''t move',
        'Laser-focused when he''s with you; phone stays face-down on the table'
    ],
    'What makes a night unforgettable:',
    'Ocean breeze, a bottle of chilled rosé, and someone who challenges every single one of my hot takes.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/farid-khoury.jpg',
    ARRAY['/profiles/farid-khoury-2.jpg', '/profiles/farid-khoury-3.jpg'],
    189
),
(
    'chuck-kowal',
    'Chuck Kowal',
    46,
    'man',
    'Bowling Alley Mechanic & Owner',
    'Milwaukee, WI',
    'Bought the 16-lane vintage bowling alley I spent twenty years fixing pinsetters in. Grease under my fingernails during the day, Friday-night perch fish fry in the lounge, and a 218 average that I''m happy to sandbag if you want to play for drinks.',
    ARRAY[
        'Can hear a jammed 1964 pinsetter belt from the parking lot and will sprint inside to fix it',
        'Owns a custom retro bowling shirt for every day of the week',
        'Firmly believes cheese curds are a complete food group'
    ],
    ARRAY[
        'Zero ego, endlessly patient, and will happily teach you how to throw a hook ball',
        'Mechanical wizard who can keep your car and appliances running forever',
        'Big-hearted Midwest charm—treats you like a queen without making it weird'
    ],
    'First date idea:',
    'After-hours glow-bowling when the place is all ours, jukebox cranked, and cold Spotted Cow on tap.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/chuck-kowal.jpg',
    ARRAY['/profiles/chuck-kowal-2.jpg', '/profiles/chuck-kowal-3.jpg'],
    190
),
(
    'harrison-prescott',
    'Harrison Prescott',
    48,
    'man',
    'Private Aviation Charter Broker',
    'Scottsdale, AZ',
    'Arranging last-minute Gulfstream charters for rock bands, CEOs, and nervous show-jumping horses out of Scottsdale Jet Center. High-energy weekday hustle, dead-quiet desert hikes at sunrise, and an appreciation for crisp mezcal on the rocks.',
    ARRAY[
        'Answers urgent flight-dispatch texts at 11 PM with alarming composure',
        'Has strong opinions about airport FBO espresso machines',
        'Refuses to check a bag even for a ten-day trip to Europe'
    ],
    ARRAY[
        'Occasional empty-leg flight hops to Cabo or Aspen when the schedule lines up',
        'Sharp, attentive conversationalist who genuinely loves hearing about your world',
        'Always has cold sparkling water, sunscreen, and a backup dinner reservation ready'
    ],
    'My idea of a perfect weekend:',
    'An impromptu hop to Sedona or Baja, no itinerary, and staying up late under desert stars.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/harrison-prescott.jpg',
    ARRAY['/profiles/harrison-prescott-2.jpg', '/profiles/harrison-prescott-3.jpg'],
    191
),
(
    'lenny-dimaggio',
    'Lenny DiMaggio',
    39,
    'man',
    'Union Stagehand',
    'Chicago, IL',
    'Local 2 IATSE rigging and lighting crew—building Broadway touring sets and arena concert stages across Chicago all week. All-black uniform at work, loud Cubs fan on Sundays, and secretly a huge softie for classic musicals and deep-dish tavern-cut pizza.',
    ARRAY[
        'Calls every piece of household furniture ''a two-man lift''',
        'Carries a Leatherman multi-tool and black gaffer tape even to weddings',
        'Points out poorly aimed spotlights in every restaurant we walk into'
    ],
    ARRAY[
        'Can sneak us into soundcheck or score last-minute theater house seats',
        'Warm, protective South Side charm with a laugh that fills the whole room',
        'Fixes anything in your apartment in five minutes flat without lecturing you'
    ],
    'What I bring to the table:',
    'Endless backstage gossip, homemade Italian beef sandwiches, and the best bear hugs in Cook County.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/lenny-dimaggio.jpg',
    ARRAY['/profiles/lenny-dimaggio-2.jpg', '/profiles/lenny-dimaggio-3.jpg'],
    192
),
(
    'bruno-ferraro',
    'Bruno Ferraro',
    44,
    'man',
    'Neighborhood Butcher Shop Owner',
    'Philadelphia, PA',
    'Running my grandfather''s South Philly corner butcher shop—hand-tying porchetta, dry-aging ribeyes, and trading neighborhood gossip across the marble counter since 6 AM. Big heart, sharp knives, and a Sunday gravy that will ruin every other restaurant for you.',
    ARRAY[
        'Gets visibly distressed if you order a ribeye cooked past medium-rare',
        'Hands you two pounds of homemade sweet Italian sausage on the second date',
        'Still argues loudly with the TV during every Eagles game'
    ],
    ARRAY[
        'Feeds you like royalty and genuinely lights up watching you enjoy a meal',
        'Old-school devoted partner who remembers your favorite flowers and checks in daily',
        'Warm, booming laugh and zero tolerance for pretense'
    ],
    'My love language is:',
    'Sending you home with hand-cut filets wrapped in butcher paper and cooking you dinner three nights a week.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/bruno-ferraro.jpg',
    ARRAY['/profiles/bruno-ferraro-2.jpg', '/profiles/bruno-ferraro-3.jpg'],
    193
),
(
    'malcolm-graves',
    'Malcolm Graves',
    49,
    'man',
    'College History Professor',
    'Burlington, VT',
    'Tenured professor of 19th-century maritime history who grades essays by a woodstove and spends summers paddling wooden canoes on Lake Champlain. Dry British-dry wit, shelves bowing under old maps, and a genuine fascination with how people tick.',
    ARRAY[
        'Cannot resist turning a casual museum stroll into an impromptu 45-minute lecture',
        'Owns seven corduroy jackets with actual elbow patches',
        'Has two thousand books and still refuses to get a Kindle'
    ],
    ARRAY[
        'Endlessly curious about your thoughts and asks the best follow-up questions',
        'Cozy, steady, deeply romantic in a handwritten-letters-and-mulled-cider kind of way',
        'Makes phenomenal French onion soup from scratch on snowy Sundays'
    ],
    'You''ll win me over immediately if:',
    'You love rainy bookstore afternoons, sharp banter, and debating totally meaningless historical trivia over Pinot Noir.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/malcolm-graves.jpg',
    ARRAY['/profiles/malcolm-graves-2.jpg', '/profiles/malcolm-graves-3.jpg'],
    194
),
(
    'jesse-keliikoa',
    'Jesse Keliikoa',
    37,
    'man',
    'Charter Fishing Guide',
    'Kailua-Kona, HI',
    'Running deep-sea ahi and ono charters off the Kona coast at dawn and playing slack-key guitar on the lanai at sunset. Saltwater in my hair, fresh poke in the cooler, and zero interest in rushing through a single good afternoon.',
    ARRAY[
        'Owns exactly one pair of closed-toe shoes and isn''t sure where they are',
        'Will stop mid-sentence if a pod of spinner dolphins swims past the harbor',
        'Considers 62 degrees ''freezing winter weather'''
    ],
    ARRAY[
        'Effortlessly warm aloha spirit that makes every day feel like a deep exhale',
        'Strong, sun-tanned, and will grill you fresh-caught mahi-mahi right off the boat',
        'Knows every hidden lava-rock tidepool and quiet sunset cove on the Big Island'
    ],
    'Best way to spend an afternoon:',
    'Floating in turquoise water off the stern, cold mango slices on deck, and watching the sky turn purple.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/jesse-keliikoa.jpg',
    ARRAY['/profiles/jesse-keliikoa-2.jpg', '/profiles/jesse-keliikoa-3.jpg'],
    195
),
(
    'arthur-pendelton',
    'Arthur Pendelton',
    47,
    'man',
    'Antique Restoration Shop Owner',
    'Savannah, GA',
    'Bringing 18th-century mahogany sideboards, tarnished brass chandeliers, and forgotten estate finds back to life in a carriage-house workshop off Jones Street. Smells faintly of beeswax and cedar shavings, moves at Savannah speed, and loves a sharp sense of humor.',
    ARRAY[
        'Secretly inspects the dovetail joinery on every dresser in every hotel room',
        'Takes forty minutes to choose the right brass hinge for a cabinet door',
        'Will politely rescue stray vintage chairs from neighborhood curbs'
    ],
    ARRAY[
        'Patient, steady craftsman''s hands and genuine Southern courtesy without the cheese',
        'Restored his own historic brick townhouse with a hidden walled garden out back',
        'Knows every quiet jazz courtyard and late-night oyster bar in the historic district'
    ],
    'Something I''m surprisingly good at:',
    'Mixing a proper Sazerac, restoring heirloom silver, and planning zero-stress weekend road trips to the coast.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/arthur-pendelton.jpg',
    ARRAY['/profiles/arthur-pendelton-2.jpg', '/profiles/arthur-pendelton-3.jpg'],
    196
),
(
    'sal-moretti',
    'Sal Moretti',
    41,
    'man',
    'Family-Run Pizzeria Owner',
    'Hoboken, NJ',
    'Tossing 72-hour fermented sourdough pies in a coal-fired brick oven on Washington Street just like my dad taught me. Flour on my forearms, Sinatra on the speakers, and a fiercely held belief that folding your slice is non-negotiable.',
    ARRAY[
        'Will physically wince if you ask for ranch dressing with a Margherita pie',
        'Calls his mother every single morning at 8 AM sharp to argue about tomato sauce',
        'Always smells faintly of fresh basil, oregano, and toasted crust'
    ],
    ARRAY[
        'Brings you a hot fresh-out-of-the-oven pie at midnight after a brutal workday',
        'Big-hearted, funny, and genuinely loves spoiling the person he''s seeing',
        'Knows every hidden Hudson River waterfront bench with the best skyline view'
    ],
    'The fastest way to impress me:',
    'Order your slice crispy, talk trash during trivia night, and let me cook for you on Sundays.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/sal-moretti.jpg',
    ARRAY['/profiles/sal-moretti-2.jpg', '/profiles/sal-moretti-3.jpg'],
    197
),
(
    'scott-abernathy',
    'Scott Abernathy',
    42,
    'man',
    'Golf Course Superintendent',
    'Charleston, SC',
    'Turfgrass scientist running a coastal Lowcountry golf course—up before sunrise checking dew lines on the greens and off the clock by mid-afternoon for kayak paddles and cold oysters. Sun-tanned, easygoing, and strangely passionate about soil pH.',
    ARRAY[
        'Evaluates the lawn health of every neighborhood we drive through',
        'Has a permanent subtle watch-tan line on his left wrist',
        'Is wide awake and making coffee by 5:30 AM even on vacation'
    ],
    ARRAY[
        'Free every afternoon at 3 PM for spontaneous beach walks and happy hours',
        'Steady, outdoorsy, sun-warmed energy with zero country-club snobbery',
        'Grills killer Lowcountry shrimp skewers and always remembers to bring bug spray'
    ],
    'My happy place:',
    'Barefoot on Sullivan''s Island at golden hour with a cold beer in one hand and your hand in the other.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/scott-abernathy.jpg',
    ARRAY['/profiles/scott-abernathy-2.jpg', '/profiles/scott-abernathy-3.jpg'],
    198
),
(
    'sanjay-deshmukh',
    'Sanjay Deshmukh',
    38,
    'man',
    'Indie Movie Theater Owner',
    'Austin, TX',
    'Saved a 1950s single-screen art-house cinema on South Congress where we still project 35mm prints and serve cardamom popcorn with real browned butter. Endless movie trivia, warm nerd energy, and a soft spot for late-night breakfast tacos.',
    ARRAY[
        'Will gently shush anyone whispering during the opening credits',
        'Ranks every city he visits by the quality of its repertory cinema',
        'Owns a storage unit full of original 1970s Japanese monster movie posters'
    ],
    ARRAY[
        'Private midnight screenings of your all-time favorite movie with the whole theater to ourselves',
        'Razor-sharp, self-deprecating humor and zero pretentious film-bro ego',
        'Deeply thoughtful listener who remembers your favorite snacks and stories'
    ],
    'The best first date:',
    'A chaotic 1980s cult classic in the back row followed by spicy queso and arguing about the ending until 1 AM.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/sanjay-deshmukh.jpg',
    ARRAY['/profiles/sanjay-deshmukh-2.jpg', '/profiles/sanjay-deshmukh-3.jpg'],
    199
),
(
    'mitch-braddock',
    'Mitch Braddock',
    45,
    'man',
    'Sports Memorabilia Auctioneer',
    'Kansas City, MO',
    'Authenticating game-worn 1950s baseball jerseys and running live weekend memorabilia auctions from Kansas City to Chicago. Fast talker on the podium, slow-smoked burnt-ends fanatic off it, and always down for a noisy ballpark afternoon.',
    ARRAY[
        'Can recite the 1985 Royals pitching rotation from memory unprompted',
        'Slips into auctioneer cadence when trying to get the waiter''s attention',
        'Has a framed Mickey Mantle signature insured for more than his truck'
    ],
    ARRAY[
        'Infectious storyteller who makes even a mundane Tuesday dinner feel like an event',
        'Big-hearted Midwest loyalty—shows up, follows through, and makes you feel like a priority',
        'Knows every hidden jazz club and legendary barbecue joint in KC'
    ],
    'My secret talent:',
    'Spotting a forged autograph from ten feet away and winning you the giant stuffed bear at the county fair.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#0f172a"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#2563eb"/></svg>',
    '/profiles/mitch-braddock.jpg',
    ARRAY['/profiles/mitch-braddock-2.jpg', '/profiles/mitch-braddock-3.jpg'],
    200
),
(
    'rodrigo-vega',
    'Rodrigo Vega',
    40,
    'man',
    'Customs & Freight Broker',
    'San Diego, CA',
    'Managing cross-border shipping logistics between San Diego and Baja by day, surfing dawn patrol at La Jolla Shores before the inbox explodes. Bilingual, perpetually calm under deadlines, and firmly convinced fish tacos taste better with sand on your ankles.',
    ARRAY[
        'Checks cargo vessel tracking apps like other guys check fantasy football',
        'Leaves damp wetsuits drying on his balcony railing year-round',
        'Will insist on driving across the border to Valle de Guadalupe on a random Saturday'
    ],
    ARRAY[
        'Fluent in Spanish, effortlessly warm, and knows every hidden Baja winery and taco stand',
        'Rock-steady communicator who never plays hot-and-cold texting games',
        'Great dancer who will happily spin you around the kitchen while dinner simmers'
    ],
    'What I''m weirdly proud of:',
    'Navigating international customs paperwork in my sleep and making a smoky pineapple margarita that hits just right.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#1e1b4b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#db2777"/></svg>',
    '/profiles/rodrigo-vega.jpg',
    ARRAY['/profiles/rodrigo-vega-2.jpg', '/profiles/rodrigo-vega-3.jpg'],
    201
),
(
    'pete-haggerty',
    'Pete Haggerty',
    37,
    'man',
    'Live Sound Engineer',
    'Minneapolis, MN',
    'Running front-of-house mixing boards at legendary Twin Cities indie rock clubs and summer outdoor festivals. My ears are finely tuned, my flannel collection is embarrassing, and I''ll always get you past the door line with zero fuss.',
    ARRAY[
        'Quietly critiques the room acoustics of every bar we walk into',
        'Sleeps in past 11 AM after late-night load-outs',
        'Owns roughly four hundred black band t-shirts and insists each one has a distinct vibe'
    ],
    ARRAY[
        'Makes custom late-night playlists that will introduce you to your new favorite band',
        'Calm, observant, wildly funny in a deadpan way, and zero ego',
        'Will happily drive you across town in a Minnesota blizzard without complaining once'
    ],
    'My biggest green flag:',
    'I always carry extra foam earplugs for concerts and I know where to get the best Juicy Lucy at 1 AM.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#172554"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#059669"/></svg>',
    '/profiles/pete-haggerty.jpg',
    ARRAY['/profiles/pete-haggerty-2.jpg', '/profiles/pete-haggerty-3.jpg'],
    202
),
(
    'clay-montgomery',
    'Clay Montgomery',
    43,
    'man',
    'Horse Racing Paddock Trainer',
    'Saratoga Springs, NY',
    'Conditioning thoroughbreds on the misty Saratoga backstretch at 5 AM and sipping cold bourbon on Broadway by evening. Quiet confidence, weathered boots, and a soft spot for long drives through the Adirondacks with the windows down.',
    ARRAY[
        'Wakes up before the birds and expects you to appreciate sunrise coffee',
        'Talks to nervous thoroughbreds in a softer voice than he uses with most humans',
        'Always has a faint trace of cedar shavings and saddle soap on his jacket'
    ],
    ARRAY[
        'Calm, grounded, fiercely patient—nothing flusters a guy who handles 1,100-pound racehorses',
        'Takes you to morning track workouts followed by the best diner pancakes in upstate New York',
        'Old-fashioned warmth and strong hands that know how to take care of things'
    ],
    'The best way to spend a Saturday:',
    'Morning mist at the rail, a sunny picnic on the lawn, and slow-dancing on the porch after dark.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#2a0a1e"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#d97706"/></svg>',
    '/profiles/clay-montgomery.jpg',
    ARRAY['/profiles/clay-montgomery-2.jpg', '/profiles/clay-montgomery-3.jpg'],
    203
),
(
    'damien-cruz-park',
    'Damien Cruz-Park',
    39,
    'man',
    'Mid-Sized Hotel General Manager',
    'Santa Barbara, CA',
    'Running a 70-room Spanish-revival boutique hotel three blocks from the beach—equal parts crisis therapist, wine-list curator, and chief lobby dog-petter. Polished when the guests are watching, total goofball the second we''re eating street tacos by the pier.',
    ARRAY[
        'Automatically straightens crooked picture frames and folds throw blankets in other people''s living rooms',
        'Rates every restaurant we visit on thread count, lighting warmth, and water-refill speed',
        'Gets texts from the night auditor at 2 AM about eccentric honeymooners'
    ],
    ARRAY[
        'Knows how to plan an effortlessly romantic weekend down to the last detail',
        'Warm, gracious, funny, and makes everyone at the table feel like the guest of honor',
        'Incredible cook who fuses Filipino adobo with coastal California market produce'
    ],
    'Perks of dating a hotel GM:',
    'Suite upgrades everywhere we travel, endless hospitality gossip, and breakfast in bed that actually looks like room service.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#14261c"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#c68b59"/><path d="M48 174 Q100 132 152 174 Z" fill="#7c3aed"/></svg>',
    '/profiles/damien-cruz-park.jpg',
    ARRAY['/profiles/damien-cruz-park-2.jpg', '/profiles/damien-cruz-park-3.jpg'],
    204
),
(
    'graham-ainsworth',
    'Graham Ainsworth',
    48,
    'man',
    'Heirloom Furniture Dealer',
    'Portland, ME',
    'Sourcing hand-planed Shaker tables, Danish mid-century credenzas, and coastal New England estate pieces from barns across Maine. I love crisp salt air, wooden sailboats, oysters on the half shell, and someone who appreciates things built to last.',
    ARRAY[
        'Will gently forbid you from setting a cold glass down without a coaster',
        'Turns every scenic coastal drive into a detour to an obscure estate auction',
        'Owns more heavyweight wool sweaters than any human strictly needs'
    ],
    ARRAY[
        'Quietly successful, deeply grounded, and has impeccable taste without ever being stuffy',
        'Restored a sunlit waterfront loft with a fireplace and a kitchen stocked for real cooking',
        'Attentive, affectionate, and genuinely thrilled to build something lasting'
    ],
    'What I''m drawn to:',
    'Warmth, sharp wit, and someone who loves a foggy Maine morning on the porch just as much as a candlelit dinner.',
    '<svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg"><rect width="200" height="200" rx="30" fill="#18181b"/><path d="M64 72 Q100 42 136 72 Q132 52 100 48 Q68 52 64 72 Z" fill="#1f2937"/><circle cx="100" cy="84" r="36" fill="#f2c9ac"/><path d="M48 174 Q100 132 152 174 Z" fill="#dc2626"/></svg>',
    '/profiles/graham-ainsworth.jpg',
    ARRAY['/profiles/graham-ainsworth-2.jpg', '/profiles/graham-ainsworth-3.jpg'],
    205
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
