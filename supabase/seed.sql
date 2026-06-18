-- ============================================================
-- SEED — Français (FR)
-- ============================================================

DO $$
DECLARE
  l_id uuid;
BEGIN

-- Salutations
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'salutations', 'Pozdravy / Salutations', '👋', 1) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'Bonjour',           'Dobrý deň / Dobré ráno',       'Bonjour madame !',                    1),
(l_id, 'Bonsoir',           'Dobrý večer',                   'Bonsoir monsieur !',                   2),
(l_id, 'Bonne nuit',        'Dobrú noc',                     'Bonne nuit !',                         3),
(l_id, 'Au revoir',         'Dovidenia',                     'Au revoir, à demain !',                4),
(l_id, 'Salut',             'Ahoj (neformálne)',             'Salut, ça va ?',                       5),
(l_id, 'Merci',             'Ďakujem',                       'Merci beaucoup !',                     6),
(l_id, 'De rien',           'Prosím / Nie za čo',           'Merci ! — De rien.',                   7),
(l_id, 'S''il vous plaît',  'Prosím (formálne)',             'Un café, s''il vous plaît.',           8),
(l_id, 'S''il te plaît',    'Prosím (neformálne)',           'Aide-moi, s''il te plaît.',            9),
(l_id, 'Oui',               'Áno',                           'Oui, merci !',                        10),
(l_id, 'Non',               'Nie',                           'Non, merci.',                         11),
(l_id, 'Excusez-moi',       'Prepáčte',                      'Excusez-moi, où est la gare ?',       12),
(l_id, 'Pardon',            'Odpusťte / Prepáčte',          'Pardon, je ne comprends pas.',        13);

-- Chiffres
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'chiffres', 'Čísla / Chiffres', '🔢', 2) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, order_index) VALUES
(l_id, 'Zéro',    'Nula — 0',           1),
(l_id, 'Un',      'Jeden — 1',          2),
(l_id, 'Deux',    'Dva — 2',            3),
(l_id, 'Trois',   'Tri — 3',            4),
(l_id, 'Quatre',  'Štyri — 4',         5),
(l_id, 'Cinq',    'Päť — 5',           6),
(l_id, 'Six',     'Šesť — 6',          7),
(l_id, 'Sept',    'Sedem — 7',          8),
(l_id, 'Huit',    'Osem — 8',           9),
(l_id, 'Neuf',    'Deväť — 9',         10),
(l_id, 'Dix',     'Desať — 10',        11),
(l_id, 'Vingt',   'Dvadsať — 20',      12),
(l_id, 'Trente',  'Tridsať — 30',      13),
(l_id, 'Cent',    'Sto — 100',          14),
(l_id, 'Mille',   'Tisíc — 1000',      15);

-- Couleurs
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'couleurs', 'Farby / Couleurs', '🎨', 3) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'Rouge',          'Červená',   'La rose est rouge.',    1),
(l_id, 'Bleu / Bleue',   'Modrá',     'Le ciel est bleu.',     2),
(l_id, 'Vert / Verte',   'Zelená',    'L''herbe est verte.',   3),
(l_id, 'Jaune',          'Žltá',      'Le soleil est jaune.',  4),
(l_id, 'Noir / Noire',   'Čierna',    'Le chat est noir.',     5),
(l_id, 'Blanc / Blanche','Biela',     'La neige est blanche.', 6),
(l_id, 'Gris / Grise',   'Sivá',      'Le nuage est gris.',    7),
(l_id, 'Rose',           'Ružová',    'La fleur est rose.',    8),
(l_id, 'Orange',         'Oranžová',  'La carotte est orange.',9),
(l_id, 'Violet',         'Fialová',   'La fleur est violette.',10);

-- Famille
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'famille', 'Rodina / Famille', '👨‍👩‍👧', 4) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'La mère',        'Mama / Matka',            'Ma mère s''appelle Marie.',        1),
(l_id, 'Le père',        'Otec / Tatko',            'Mon père travaille.',              2),
(l_id, 'La fille',       'Dcéra',                   'Ma fille a dix ans.',              3),
(l_id, 'Le fils',        'Syn',                     'Mon fils est étudiant.',           4),
(l_id, 'La sœur',        'Sestra',                  'J''ai une sœur.',                 5),
(l_id, 'Le frère',       'Brat',                    'Mon frère s''appelle Tomáš.',      6),
(l_id, 'La grand-mère',  'Stará mama / Babička',    'Ma grand-mère a 70 ans.',          7),
(l_id, 'Le grand-père',  'Starý otec / Dedko',      'Mon grand-père est gentil.',       8),
(l_id, 'Les parents',    'Rodičia',                 'Mes parents habitent en Slovaquie.',9),
(l_id, 'La famille',     'Rodina',                  'J''aime ma famille.',             10),
(l_id, 'Le mari',        'Manžel',                  'Mon mari s''appelle Peter.',      11),
(l_id, 'La femme',       'Manželka',                'Ma femme est médecin.',           12);

-- Phrases de base
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'phrases', 'Základné vety / Phrases de base', '💬', 5) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, order_index) VALUES
(l_id, 'Je m''appelle...',                    'Volám sa...',                          1),
(l_id, 'Comment vous appelez-vous ?',         'Ako sa voláte ?',                      2),
(l_id, 'Quel âge avez-vous ?',               'Koľko máte rokov ?',                   3),
(l_id, 'J''ai ... ans.',                      'Mám ... rokov.',                       4),
(l_id, 'Je ne comprends pas.',               'Nerozumiem.',                          5),
(l_id, 'Parlez lentement, s''il vous plaît.','Hovorte pomaly, prosím.',              6),
(l_id, 'Répétez, s''il vous plaît.',         'Zopakujte, prosím.',                   7),
(l_id, 'Où est... ?',                        'Kde je... ?',                          8),
(l_id, 'Je suis perdu(e).',                  'Stratil/a som sa.',                    9),
(l_id, 'Combien ça coûte ?',                 'Koľko to stojí ?',                    10),
(l_id, 'J''ai besoin d''aide.',              'Potrebujem pomoc.',                   11),
(l_id, 'Je suis de Slovaquie.',              'Som zo Slovenska.',                   12),
(l_id, 'Je ne parle pas bien français.',     'Nehovorím dobre po francúzsky.',      13);

-- Nourriture
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'nourriture', 'Jedlo / Nourriture', '🍽️', 6) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'Le pain',               'Chlieb / Pečivo',     'Je voudrais du pain.',             1),
(l_id, 'L''eau',                'Voda',                'De l''eau, s''il vous plaît.',     2),
(l_id, 'Le café',               'Káva',                'Un café, s''il vous plaît.',       3),
(l_id, 'Le lait',               'Mlieko',              'Du lait dans le café ?',           4),
(l_id, 'La viande',             'Mäso',                'Je mange de la viande.',           5),
(l_id, 'Le légume',             'Zelenina',            'Je mange des légumes.',            6),
(l_id, 'Le fruit',              'Ovocie',              'J''aime les fruits.',              7),
(l_id, 'Le fromage',            'Syr',                 'Du fromage, s''il vous plaît.',    8),
(l_id, 'Le vin',                'Víno',                'Un verre de vin rouge.',           9),
(l_id, 'La soupe',              'Polievka',            'La soupe est chaude.',            10),
(l_id, 'L''addition',           'Účet',                'L''addition, s''il vous plaît !', 11),
(l_id, 'Délicieux',             'Vynikajúce / Chutné', 'C''est délicieux !',             12);

-- Corps
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'corps', 'Telo / Corps humain', '🫀', 7) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'La tête',   'Hlava',                 'J''ai mal à la tête.',      1),
(l_id, 'Les yeux',  'Oči',                   'Ses yeux sont bleus.',      2),
(l_id, 'Le nez',    'Nos',                   'J''ai le nez qui coule.',   3),
(l_id, 'La bouche', 'Ústa',                  'Ouvrez la bouche.',         4),
(l_id, 'Les oreilles','Uši',                 'J''ai mal aux oreilles.',   5),
(l_id, 'Le bras',   'Ruka (od ramena)',      'Mon bras fait mal.',        6),
(l_id, 'La main',   'Ruka (dlaň)',           'Lavez-vous les mains.',     7),
(l_id, 'Le dos',    'Chrbát',                'J''ai mal au dos.',         8),
(l_id, 'Le pied',   'Noha (chodidlo)',       'Mon pied gauche fait mal.', 9),
(l_id, 'Le cœur',   'Srdce',                 'Mon cœur bat vite.',       10);

-- Voyage
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'voyage', 'Cestovanie / Voyage', '✈️', 8) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'L''aéroport',        'Letisko',              'Nous sommes à l''aéroport.',          1),
(l_id, 'L''avion',           'Lietadlo',             'L''avion part à 10h.',                2),
(l_id, 'Le train',           'Vlak',                 'Le train est en retard.',             3),
(l_id, 'La gare',            'Železničná stanica',   'Où est la gare, s''il vous plaît ?',  4),
(l_id, 'Le bus',             'Autobus',              'Je prends le bus.',                   5),
(l_id, 'L''hôtel',           'Hotel',                'Je cherche un hôtel.',                6),
(l_id, 'Une chambre',        'Izba',                 'Je voudrais une chambre pour deux.',  7),
(l_id, 'La clé',             'Kľúč',                 'Voici votre clé.',                   8),
(l_id, 'Le passeport',       'Cestovný pas',         'Mon passeport, s''il vous plaît.',    9),
(l_id, 'Le billet',          'Lístok / Letenka',     'Deux billets pour Paris.',           10),
(l_id, 'Aller-retour',       'Spiatočný lístok',     'Un aller-retour, s''il vous plaît.', 11),
(l_id, 'À quelle heure ?',   'O koľkej hodine?',     'À quelle heure part le train ?',     12),
(l_id, 'Tout droit',         'Priamo',               'Continuez tout droit.',              13),
(l_id, 'À gauche / À droite','Vľavo / Vpravo',       'Tournez à gauche.',                  14);

-- Shopping
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('fr', 'shopping', 'Nakupovanie / Shopping', '🛍️', 9) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, translation_sk, example, order_index) VALUES
(l_id, 'Le magasin',         'Obchod',               'Ce magasin est ouvert.',              1),
(l_id, 'Le marché',          'Trh / Trhovisko',      'Je vais au marché.',                  2),
(l_id, 'Combien ça coûte ?', 'Koľko to stojí?',      'Combien ça coûte, s''il vous plaît ?',3),
(l_id, 'C''est cher.',       'Je to drahé.',         'C''est trop cher pour moi.',          4),
(l_id, 'C''est bon marché.', 'Je to lacné.',         'C''est bon marché !',                 5),
(l_id, 'Je voudrais...',     'Chcel/a by som...',    'Je voudrais ce manteau.',             6),
(l_id, 'Quelle taille ?',    'Aká veľkosť?',         'Quelle taille faites-vous ?',         7),
(l_id, 'Je fais du 42.',     'Mám veľkosť 42.',      'Je fais du 42, s''il vous plaît.',    8),
(l_id, 'La caisse',          'Pokladňa',             'La caisse est là-bas.',               9),
(l_id, 'Je paye par carte.', 'Platím kartou.',       'Je peux payer par carte ?',          10),
(l_id, 'En espèces',         'V hotovosti',          'Je paie en espèces.',                11),
(l_id, 'Le reçu',            'Účtenka',              'Le reçu, s''il vous plaît.',         12),
(l_id, 'Les soldes',         'Výpredaj',             'Il y a des soldes aujourd''hui !',    13),
(l_id, 'Ouvert / Fermé',     'Otvorené / Zatvorené', 'Le magasin est fermé.',              14),
(l_id, 'Je regarde seulement.','Iba sa pozerám.',    'Non merci, je regarde seulement.',   15);

END $$;

-- ============================================================
-- SEED — English (EN)
-- ============================================================

DO $$
DECLARE
  l_id uuid;
BEGIN

-- Greetings
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'greetings', 'Pozdravy / Greetings', '👋', 1) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Hello',           'HE-loh',          'Ahoj / Dobrý deň',             'Hello! How are you?',              1),
(l_id, 'Good morning',    'gud MOR-ning',    'Dobré ráno',                    'Good morning, everyone!',          2),
(l_id, 'Good afternoon',  'gud af-ter-NOON', 'Dobré popoludnie',              'Good afternoon, sir.',             3),
(l_id, 'Good evening',    'gud EEV-ning',    'Dobrý večer',                   'Good evening!',                    4),
(l_id, 'Good night',      'gud NAIT',        'Dobrú noc',                     'Good night, sleep well.',          5),
(l_id, 'Goodbye',         'gud-BAI',         'Dovidenia',                     'Goodbye, see you tomorrow!',       6),
(l_id, 'See you later',   'see yu LAY-ter',  'Uvidíme sa neskôr',            'See you later!',                   7),
(l_id, 'Thank you',       'THANK yu',        'Ďakujem',                       'Thank you very much!',             8),
(l_id, 'You''re welcome', 'yor WEL-kum',     'Prosím / Niet za čo',          'Thank you! — You''re welcome.',    9),
(l_id, 'Please',          'PLEEZ',           'Prosím',                        'A coffee, please.',               10),
(l_id, 'Yes / No',        'yes / noh',       'Áno / Nie',                     'Yes, please. No, thank you.',     11),
(l_id, 'Excuse me',       'eks-KYOOZ mee',   'Prepáčte / Dovolíte',          'Excuse me, where is the station?',12),
(l_id, 'Sorry',           'SOR-ee',          'Ospravedlňujem sa',            'Sorry, I don''t understand.',     13);

-- Numbers
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'numbers', 'Čísla / Numbers', '🔢', 2) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, order_index) VALUES
(l_id, 'Zero',        'ZEE-roh',      'Nula — 0',         1),
(l_id, 'One',         'wun',          'Jedna — 1',         2),
(l_id, 'Two',         'too',          'Dva — 2',           3),
(l_id, 'Three',       'three',        'Tri — 3',           4),
(l_id, 'Four',        'for',          'Štyri — 4',        5),
(l_id, 'Five',        'faiv',         'Päť — 5',          6),
(l_id, 'Six',         'siks',         'Šesť — 6',         7),
(l_id, 'Seven',       'SEV-en',       'Sedem — 7',         8),
(l_id, 'Eight',       'ayt',          'Osem — 8',          9),
(l_id, 'Nine',        'nain',         'Deväť — 9',        10),
(l_id, 'Ten',         'ten',          'Desať — 10',       11),
(l_id, 'Twenty',      'TWEN-tee',     'Dvadsať — 20',     12),
(l_id, 'Fifty',       'FIF-tee',      'Päťdesiat — 50',   13),
(l_id, 'One hundred', 'wun HUN-dred', 'Sto — 100',        14),
(l_id, 'One thousand','wun THOU-zend','Tisíc — 1000',     15);

-- Colours
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'colours', 'Farby / Colours', '🎨', 3) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Red',    'red',     'Červená',  'The apple is red.',    1),
(l_id, 'Blue',   'bloo',    'Modrá',    'The sky is blue.',     2),
(l_id, 'Green',  'green',   'Zelená',   'The grass is green.',  3),
(l_id, 'Yellow', 'YEL-oh',  'Žltá',     'The sun is yellow.',   4),
(l_id, 'Black',  'blak',    'Čierna',   'The cat is black.',    5),
(l_id, 'White',  'wait',    'Biela',    'Snow is white.',       6),
(l_id, 'Grey',   'gray',    'Sivá',     'The cloud is grey.',   7),
(l_id, 'Pink',   'pink',    'Ružová',   'The flower is pink.',  8),
(l_id, 'Orange', 'OR-enj',  'Oranžová', 'Carrots are orange.',  9),
(l_id, 'Purple', 'PUR-pel', 'Fialová',  'The dress is purple.', 10);

-- Family
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'family', 'Rodina / Family', '👨‍👩‍👧', 4) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Mother',      'MUH-ther',        'Mama / Matka',         'My mother is kind.',              1),
(l_id, 'Father',      'FAH-ther',        'Otec / Tatko',         'My father works hard.',           2),
(l_id, 'Daughter',    'DAW-ter',         'Dcéra',                'My daughter is ten years old.',   3),
(l_id, 'Son',         'sun',             'Syn',                  'My son is a student.',            4),
(l_id, 'Sister',      'SIS-ter',         'Sestra',               'I have one sister.',              5),
(l_id, 'Brother',     'BRU-ther',        'Brat',                 'My brother is tall.',             6),
(l_id, 'Grandmother', 'GRAND-muh-ther',  'Stará mama / Babička', 'My grandmother is 70.',           7),
(l_id, 'Grandfather', 'GRAND-fah-ther',  'Starý otec / Dedko',   'My grandfather is kind.',         8),
(l_id, 'Parents',     'PAIR-ents',       'Rodičia',              'My parents live in Slovakia.',    9),
(l_id, 'Family',      'FAM-i-lee',       'Rodina',               'I love my family.',              10),
(l_id, 'Husband',     'HUZ-bend',        'Manžel',               'My husband is Peter.',           11),
(l_id, 'Wife',        'waif',            'Manželka',             'My wife is a doctor.',           12);

-- Basic phrases
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'phrases', 'Základné vety / Basic phrases', '💬', 5) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, order_index) VALUES
(l_id, 'My name is...',            'mai naym iz',          'Volám sa...',                      1),
(l_id, 'What is your name?',       'wot iz yor naym',      'Ako sa voláte?',                   2),
(l_id, 'How old are you?',         'hau ohld ar yoo',      'Koľko máte rokov?',               3),
(l_id, 'I am ... years old.',      'ai am ... yeerz ohld', 'Mám ... rokov.',                   4),
(l_id, 'I don''t understand.',     'ai dohnt un-der-STAND','Nerozumiem.',                      5),
(l_id, 'Please speak slowly.',     'pleez speek SLOH-lee', 'Hovorte pomaly, prosím.',          6),
(l_id, 'Can you repeat that?',     'kan yoo ree-PEET that','Môžete to zopakovať?',            7),
(l_id, 'Where is...?',             'wair iz',              'Kde je...?',                       8),
(l_id, 'I am lost.',               'ai am lost',           'Stratil/a som sa.',               9),
(l_id, 'How much does it cost?',   'hau much duz it kost', 'Koľko to stojí?',                10),
(l_id, 'I need help.',             'ai need help',         'Potrebujem pomoc.',               11),
(l_id, 'I am from Slovakia.',      'ai am from sloh-VAK-ee-ah','Som zo Slovenska.',           12),
(l_id, 'I don''t speak English well.','ai dohnt speek ING-glish wel','Nehovorím dobre po anglicky.',13);

-- Food
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'food', 'Jedlo / Food', '🍽️', 6) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Bread',      'bred',       'Chlieb / Pečivo',    'I would like some bread.',       1),
(l_id, 'Water',      'WAW-ter',    'Voda',               'A glass of water, please.',      2),
(l_id, 'Coffee',     'KOF-ee',     'Káva',               'One coffee, please.',            3),
(l_id, 'Milk',       'milk',       'Mlieko',             'Milk in the coffee?',            4),
(l_id, 'Meat',       'meet',       'Mäso',               'I eat meat.',                   5),
(l_id, 'Vegetables', 'VEJ-teh-belz','Zelenina',          'I like vegetables.',            6),
(l_id, 'Fruit',      'froot',      'Ovocie',             'I love fruit.',                 7),
(l_id, 'Cheese',     'cheez',      'Syr',                'Some cheese, please.',          8),
(l_id, 'Wine',       'wain',       'Víno',               'A glass of red wine.',          9),
(l_id, 'Soup',       'soop',       'Polievka',           'The soup is hot.',             10),
(l_id, 'The bill',   'the bil',    'Účet',               'The bill, please!',            11),
(l_id, 'Delicious',  'deh-LISH-us','Vynikajúce / Chutné','This is delicious!',           12);

-- Body
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'body', 'Telo / Body', '🫀', 7) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Head',       'hed',        'Hlava',              'I have a headache.',    1),
(l_id, 'Eyes',       'aiz',        'Oči',                'Her eyes are blue.',    2),
(l_id, 'Nose',       'nohz',       'Nos',                'My nose is running.',   3),
(l_id, 'Mouth',      'mowth',      'Ústa',               'Open your mouth.',      4),
(l_id, 'Ears',       'eerz',       'Uši',                'My ears hurt.',         5),
(l_id, 'Arm',        'arm',        'Ruka (od ramena)',   'My arm is broken.',     6),
(l_id, 'Hand',       'hand',       'Ruka (dlaň)',        'Wash your hands.',      7),
(l_id, 'Back',       'bak',        'Chrbát',             'My back hurts.',        8),
(l_id, 'Foot / Feet','fut / feet', 'Noha / Nohy',        'My feet are tired.',    9),
(l_id, 'Heart',      'hart',       'Srdce',              'My heart beats fast.', 10);

-- Travel
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'travel', 'Cestovanie / Travel', '✈️', 8) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Airport',            'AIR-port',       'Letisko',              'We are at the airport.',        1),
(l_id, 'Plane',              'playn',          'Lietadlo',             'The plane leaves at 10.',       2),
(l_id, 'Train',              'trayn',          'Vlak',                 'The train is late.',            3),
(l_id, 'Train station',      'trayn STAY-shun','Železničná stanica',   'Where is the train station?',   4),
(l_id, 'Bus',                'bus',            'Autobus',              'I take the bus.',               5),
(l_id, 'Hotel',              'hoh-TEL',        'Hotel',                'I am looking for a hotel.',     6),
(l_id, 'Room',               'room',           'Izba',                 'A room for two, please.',       7),
(l_id, 'Key',                'kee',            'Kľúč',                 'Here is your key.',            8),
(l_id, 'Passport',           'PAS-port',       'Cestovný pas',         'Your passport, please.',        9),
(l_id, 'Ticket',             'TIK-et',         'Lístok / Letenka',     'Two tickets to London.',       10),
(l_id, 'Return ticket',      'ree-TURN TIK-et','Spiatočný lístok',     'A return ticket, please.',     11),
(l_id, 'What time is it?',   'wot taim iz it', 'Koľko je hodín?',     'Excuse me, what time is it?',  12),
(l_id, 'Taxi',               'TAK-see',        'Taxi',                 'Can you call me a taxi?',      13),
(l_id, 'Straight ahead',     'strayt ah-HED',  'Priamo',               'Go straight ahead.',           14),
(l_id, 'Turn left / right',  'turn left / rait','Vľavo / Vpravo',     'Turn left at the corner.',     15);

-- Shopping
INSERT INTO lessons (language, key, title, icon, order_index) VALUES ('en', 'shopping', 'Nakupovanie / Shopping', '🛍️', 9) RETURNING id INTO l_id;
INSERT INTO words (lesson_id, word, pronunciation, translation_sk, example, order_index) VALUES
(l_id, 'Shop / Store',     'shop / stor',    'Obchod',               'This shop is open.',             1),
(l_id, 'Market',           'MAR-ket',        'Trh / Trhovisko',      'I go to the market.',            2),
(l_id, 'How much is this?','hau much iz this','Koľko to stojí?',     'How much is this, please?',      3),
(l_id, 'It''s expensive.', 'its eks-PEN-siv','Je to drahé.',         'This is too expensive.',         4),
(l_id, 'It''s cheap.',     'its cheep',      'Je to lacné.',         'That''s cheap!',                 5),
(l_id, 'I would like...', 'ai wud laik',    'Chcel/a by som...',    'I would like this jacket.',      6),
(l_id, 'What size?',       'wot saiz',       'Aká veľkosť?',        'What size do you wear?',         7),
(l_id, 'I wear size...',   'ai wair saiz',   'Nosím veľkosť...',    'I wear size 42.',                8),
(l_id, 'Cash register',    'kash REJ-is-ter','Pokladňa',             'The till is over there.',        9),
(l_id, 'I pay by card.',   'ai pay by kard', 'Platím kartou.',       'Can I pay by card?',            10),
(l_id, 'Cash',             'kash',           'Hotovosť',             'I pay in cash.',                11),
(l_id, 'Receipt',          'ree-SEET',       'Účtenka',              'Can I have a receipt?',         12),
(l_id, 'Sale',             'sayl',           'Výpredaj',             'There is a big sale today!',    13),
(l_id, 'Open / Closed',    'OH-pen / klohzd','Otvorené / Zatvorené', 'The shop is closed.',           14),
(l_id, 'Just looking.',    'just LUK-ing',   'Iba sa pozerám.',      'No thanks, just looking.',      15);

END $$;
