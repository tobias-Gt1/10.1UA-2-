-- =====================================================================
-- Vaar mee over de Oudegracht (1929) – startinhoud
-- Bron: hoofdstuk 6 van docs/MASTER_PROMPT.md (bronmateriaal HUA)
--
-- ⏱️ Tijden zijn schattingen (stilstaande beelden, elke 4 sec).
--    Zet ze precies goed met de knop "Gebruik huidige videotijd" in het CMS.
-- 📍 Coördinaten met * in de MASTER_PROMPT zijn geschat; verslepen in het CMS.
-- =====================================================================

USE oudegracht;

SET NAMES utf8mb4;

-- ---------------------------------------------------------------------
-- Plekken (in vaarvolgorde)
-- Kolommen: nummer, titel, tekst, weetje, kijkvraag, tijd (sec), lat, lng,
--           is_brug, volgorde
-- ---------------------------------------------------------------------
INSERT INTO locaties
  (nummer, titel_nl, tekst_nl, weetje_nl, kijkvraag_nl,
   tijd_seconden, lat, lng, is_brug, volgorde)
VALUES
  -- start (0:00) – coördinaten geschat
  ('start', 'Start van de vaart',
   'Tussen de Gaardbrug en de Bezembrug ligt een bijzonder stuk Oudegracht. Je ziet oude bruggen, handelshuizen en kelders aan het water.',
   NULL,
   'Hoeveel bruggen tel jij tijdens de vaart?',
   0.00, 52.088600, 5.121500, 0, 1),

  -- 1 (0:40)
  ('1', 'De Gaardbrug',
   'De Gaardbrug heet naar de tuin van de bisschop. Zo''n tuin noemde men vroeger een ''gaard''. Vanaf deze brug zie je de gracht en de Domtoren.',
   'Veel mensen maken hier foto''s, omdat je de Domtoren zo mooi ziet.',
   'Zie jij de bomen langs het water?',
   40.00, 52.089200, 5.121170, 1, 2),

  -- 1a (0:56) – coördinaten geschat
  ('1a', 'De werven en werfkelders',
   'Hier ligt de straat hoog en de kade laag aan het water. Die kade heet een werf. In de kelders eronder bewaarden handelaren hun spullen. Schepen leverden alles tot aan de deur.',
   'Zo werd de Oudegracht een belangrijke handelsroute door de stad.',
   'Zie je de deuren van de kelders onderaan de muur?',
   56.00, 52.089450, 5.120850, 0, 3),

  -- 1b (1:04) – coördinaten geschat
  -- TODO: vragen aan Ellen – tekst ontbreekt (bronmateriaal heeft alleen een foto)
  ('1b', 'Café De Postillon',
   '',
   NULL,
   NULL,
   64.00, 52.089300, 5.121000, 0, 4),

  -- 1c (1:12)
  -- TODO: vragen aan Ellen – tekst ontbreekt (bronmateriaal heeft alleen foto's)
  ('1c', 'Lijnmarkt / Lichte Gaard',
   '',
   NULL,
   NULL,
   72.00, 52.089710, 5.120460, 0, 5),

  -- 2 (1:28)
  ('2', 'De Maartensbrug',
   'Dit is de oudste brug over de Oudegracht. De eerste stenen brug kwam er in 1404. In 1906 werd hij breder gemaakt, voor het drukke verkeer en de paardentram.',
   'Vroeger heette hij de Borchbrug. Nu is hij genoemd naar Sint-Maarten, de beschermheilige van Utrecht.',
   'Zie je de tram boven op de brug rijden?',
   88.00, 52.090400, 5.120380, 1, 6),

  -- 2a (1:46) – coördinaten geschat
  ('2a', 'De Vismarkt',
   'De Vismarkt is de oudste markt van Utrecht. Al eeuwenlang wordt hier vis verkocht. Daarom heet dit stuk van de gracht ook zo.',
   NULL,
   NULL,
   106.00, 52.090700, 5.120350, 0, 7),

  -- 3 (1:50) – coördinaten geschat
  ('3', 'De Kalisbrug',
   'Op deze brug werd vroeger vis verkocht. De vis bleef vers in manden in het water: viskaren. Was er genoeg vis? Dan riep de stadsomroeper dat de verkoop begon.',
   'De laatste ouderwetse viswinkel aan de Vismarkt ging pas in 1970 dicht.',
   NULL,
   110.00, 52.091100, 5.120100, 1, 8),

  -- 5 (2:14) – let op: nummer 4 ontbreekt in het bronmateriaal (vraag voor Ellen)
  ('5', 'De Stadhuisbrug en het stadhuis',
   'Hier staat het stadhuis. Al sinds de 14e eeuw bestuurt de stad Utrecht vanaf deze plek. Op het plein boven het water werd belangrijk nieuws voorgelezen.',
   'Deze brug was eerst twee bruggen: de Broodbrug en de Huidenbrug.',
   'Hoeveel mensen staan er op de brug te kijken?',
   134.00, 52.091570, 5.119650, 1, 9),

  -- einde (2:40) – coördinaten geschat
  ('einde', 'Onder het stadhuis door',
   'De boot vaart onder het stadhuis door. Hier stopt de film uit 1929. Wil je nog eens? Tik op een punt op de kaart!',
   NULL,
   NULL,
   160.00, 52.091660, 5.118420, 0, 10);

-- ---------------------------------------------------------------------
-- Archieffoto's: worden in stap 9 via het CMS geüpload (niet hier).
-- Link per foto: https://hetutrechtsarchief.nl/beeld/<CODE>
--
-- 1     Gaardbrug:     E154E77CBAE1BBADE0538F04000A554F, 0B35692A2EFE5C49924AB82E3B6FEA43
-- 1a    Werven:        17304FEB14DD50B580B52031DBDAE08C
-- 1b    Postillon:     FF48325FF02695B5E0538F04000A4889
-- 1c    Lijnmarkt (max. 3): B92A187339A5B6C3E0534701000ABA07, 74208D558E535B50BA7C6690258D82BD,
--                      FCC5D27D5122834BE0538F04000A363D, 914585185317B66CE0534701000A4FFB,
--                      E7B5AE826B105025BA2D34396DA909A1
-- 2     Maartensbrug (max. 3): C744769E072555D49E2E03E92DBCB604, 62665B8EA2525EC3A01EDA19075CF809,
--                      B2BD88E3DE5B2173E0534701000A486F, 9196B3E9A5CA84CCE0534701000AE217,
--                      40B5CB65EE7835E2E0638F04000A82E2
-- 2a    Vismarkt:      72DD2DCB9BAC546FBBBCF5C1111CC735
-- 3     Kalisbrug:     452C4EF2E0F15EDA9ACADF86F8E57F51, B92F162A1FAB12C0E0534701000A2676,
--                      B92C390A7BF7CB12E0534701000AB712
--                      (TODO: vragen aan Ellen – de eerste staat dubbel in het bronmateriaal)
-- 5     Stadhuisbrug (max. 3): AA8056D41AB75229B8D85A70192C714D, E368FFAC3A8A51798AB601A94CEAB7AE,
--                      DB73D181F47BBAE0E0538F04000AC07C, B92BB223D89518E0E0534701000A7B09
-- ---------------------------------------------------------------------

-- ---------------------------------------------------------------------
-- Losse teksten (regels gescheiden met \n; de webapp maakt er alinea's van)
-- ---------------------------------------------------------------------
INSERT INTO teksten (sleutel, tekst_nl) VALUES
  ('intro',
   'Vaar mee over de Oudegracht!\nHet is 1929. Je zit in een bootje op de Oudegracht in Utrecht.\n👉 Tik op een punt op de kaart om erheen te varen.\n👀 Kijk goed: wat is hetzelfde als nu, en wat is anders?'),

  ('colofon',
   'Over deze app\nHet Utrechts Archief is het geheugen van de stad en provincie Utrecht. Het archief bewaart bronnen over de Utrechtse geschiedenis en maakt ze voor iedereen toegankelijk.\nDe film: Polygoon, Utrecht, zooals u het niet kent (1929). Collectie Het Utrechts Archief.\nGemaakt door: Valerio en Tobias (team Lucky nr 13), Webdevelopment, Grafisch Lyceum Utrecht, voor de tentoonstelling Ontmoet de Oudegracht (2027).\nKaart: © OpenStreetMap-bijdragers.\nGeluiden: TODO: bronnen invullen.'),

  ('einde',
   'De boot vaart onder het stadhuis door. Hier stopt de film uit 1929. Wil je nog eens? Tik op een punt op de kaart!');

-- ---------------------------------------------------------------------
-- Eén CMS-gebruiker
-- Gebruikersnaam: beheer
-- Wachtwoord:     Oudegracht2027!
-- ⚠️ WIJZIG DIT WACHTWOORD DIRECT NA DE INSTALLATIE (zie README).
-- ---------------------------------------------------------------------
INSERT INTO gebruikers (gebruikersnaam, wachtwoord) VALUES
  ('beheer', '$2y$10$c7h9FYlAjklDQmlWRMYQZ.k7R10JaV9pprJet6.UtXUvQ/THsKyvO');
