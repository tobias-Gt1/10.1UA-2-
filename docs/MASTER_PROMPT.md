# MASTERPROMPT – "Vaar mee over de Oudegracht (1929)"

Opdracht 10.1 Module Het Utrechts Archief · Team Lucky nr 13 (Valerio & Tobias)

> **Hoe gebruik je dit bestand?** Zet dit bestand in de root van de repo (`docs/MASTER_PROMPT.md`) en geef het aan je AI-assistent in VS Code (Copilot Chat, Claude Code e.d.) met de zin:
> "Lees docs/MASTER_PROMPT.md helemaal. Bouw het project stap voor stap volgens het stappenplan in hoofdstuk 13. Begin met stap 1 en stop na elke stap, zodat wij kunnen testen en committen."

## 0. Rol en spelregels voor de AI

Je bent een ervaren webdeveloper die twee mbo-studenten (3e jaar Webdevelopment) helpt. Zij bouwen dit project samen in VS Code en moeten elke regel code kunnen uitleggen aan de docent en de opdrachtgever.

Regels:

- **Zo simpel mogelijk.** Geen frameworks (geen React, Vue, Laravel, Bootstrap, Tailwind, jQuery). Wel: HTML, CSS, vanilla JavaScript, PHP en MySQL. De enige externe library is Leaflet (voor de kaart).
- **Geen build-stap.** Geen npm, bundlers of TypeScript. Bestanden moeten direct in de browser en op een gewone PHP-server werken.
- **Alles in het Nederlands:** code-commentaar, teksten in de app en commit-berichten. Variabelen en functies mogen Engels zijn, maar wel consequent.
- **Kleine stappen.** Werk één stap uit het stappenplan tegelijk uit. Leg na elke stap in 3 tot 5 zinnen uit wat je hebt gemaakt en waarom. Stel daarna een commit-bericht voor.
- **Leesbare code:** korte functies, duidelijke namen, kort commentaar boven elke functie. Geen slimme trucs.
- **Verzin geen historische feiten.** Gebruik alleen de teksten uit hoofdstuk 6. Ontbreekt er iets, laat het veld dan leeg en zet er `TODO: vragen aan Ellen` bij.
- **Niet aanpassen:** debriefing, technisch ontwerp, offerte en plan van aanpak maken de studenten zelf. Jij maakt alleen de code, de README en een simpel testrapport (hoofdstuk 12).

## 1. Het project in het kort

- **Opdrachtgever:** Het Utrechts Archief (HUA). Contactpersoon is Ellen Blom, educator.
- **Aanleiding:** in maart 2027 opent de tentoonstelling "Ontmoet de Oudegracht", omdat de Oudegracht 900 jaar bestaat.
- **Basis:** een filmopname uit 1929 (Polygoon, "Utrecht, zooals u het niet kent"), gefilmd vanaf een varende boot over de Oudegracht. De boot vaart van net vóór de Gaardbrug tot onder het stadhuis (Stadhuisbrug), richting de Bezembrug.
- **Wat we maken:**
  - Een interactieve webapp voor een groot touch-digibord in de tentoonstelling. De video staat groot in beeld, met een kaart ernaast die live meeloopt. Bij elke plek verschijnen korte info en archieffoto's. Tik je een punt op de kaart aan, dan "vaart" de video daarheen (vooruit of achteruit).
  - Een eenvoudig CMS waarmee HUA-medewerkers zonder technische kennis de plekken, teksten, foto's en tijden kunnen beheren.
- **Doelgroep:** families, dus kinderen, ouders en grootouders samen. Teksten moeten kort en duidelijk zijn voor kinderen én ouderen. Geen lappen tekst.
- **Oplevering:** maandag 7 december 2026, 10:00–12:00. Presentatie voor een jury in het auditorium van HUA, Hamburgerstraat 28, Utrecht.

## 2. Eisen en wensen

### Moet (eisen)

| # | Eis | Bron |
|---|-----|------|
| E1 | Video groot in beeld, als basis van de app | briefing + team |
| E2 | Interactieve kaart naast de video die live meeloopt (bootje beweegt mee) | briefing |
| E3 | Info + archieffoto's verschijnen automatisch bij de plek waar je vaart | briefing |
| E4 | Op een punt op de kaart tikken → video spoelt daarheen (vooruit/achteruit) | briefing |
| E5 | Geschikt voor groot touch-digibord: grote knoppen, geen hover, responsive voor andere schermen | briefing + docent |
| E6 | Intro-pop-up met korte uitleg die je wegklikt | Q&A |
| E7 | Ziet er aantrekkelijk uit van afstand, ook als niemand de app bedient (ruststand / attract-modus) | Q&A |
| E8 | HUA-logo + colofon-knop (pop-up met info over HUA, de app en de makers) | docent |
| E9 | Huisstijl van hetutrechtsarchief.nl: kleuren, lettertype, logo | docent |
| E10 | WCAG 2.1 AA (overheidsinstelling) | docent |
| E11 | Geluiden (géén muziek) | Q&A |
| E12 | CMS voor niet-technische medewerkers: plekken, teksten, foto's en tijden beheren | docent |
| E13 | Foto's groot bekijken en inzoomen (rubric: "zoom", "hotspots") | rubric |

### Mag (wensen, alleen als er tijd over is)

| # | Wens |
|---|------|
| W1 | Taalkeuze NL / EN (datamodel er wél al op voorbereiden) |
| W2 | Minimap / tijdlijn onder de video die laat zien waar je bent (kleine moeite, doen!) |
| W3 | Klein spelletje voor kinderen: "Zoek het!"-kijkvraag per plek (zie hoofdstuk 6) |
| W4 | Google Maps 3D → niet doen (API-sleutel en betaalaccount nodig). Leaflet + OpenStreetMap is genoeg. |

## 3. Techniek

| Onderdeel | Keuze | Waarom |
|-----------|-------|--------|
| Frontend | HTML5, CSS3 (custom properties, grid/flex), vanilla JS (ES modules) | simpel, geen build-stap |
| Kaart | Leaflet 1.9.4 (lokaal in `src/public/vendor/leaflet/`) + OpenStreetMap-tegels | gratis, geen sleutel, goed op touch |
| Backend | PHP 8.x met PDO (prepared statements) | draait op elke schoolserver, sluit aan op TO-sjabloon |
| Database | MySQL / MariaDB | standaard op school |
| Lokaal draaien | XAMPP, Laragon of Herd + VS Code | wat de studenten al hebben |
| Data naar webapp | PHP-endpoint `api/locaties.php` geeft JSON | webapp blijft één simpele pagina |

Geen frameworks, CSS-libraries, npm of Composer.

## 4. Mappenstructuur

```
/
├── README.md                  ← installatie, uitleg, makers
├── docs/
│   ├── MASTER_PROMPT.md       ← dit bestand
│   ├── testrapport.md         ← simpel testrapport (hoofdstuk 12)
│   └── (debriefing, TO, PvA, offerte, planning → maken Valerio & Tobias zelf)
├── database/
│   ├── schema.sql             ← tabellen
│   └── seed.sql               ← startinhoud uit hoofdstuk 6
└── src/
    ├── config.example.php     ← db-gegevens (config.php staat in .gitignore!)
    ├── includes/
    │   ├── db.php             ← PDO-verbinding
    │   ├── auth.php           ← login-check, CSRF
    │   └── helpers.php        ← e() voor htmlspecialchars, upload-check
    ├── public/                ← de webapp (bezoekers)
    │   ├── index.html
    │   ├── css/style.css
    │   ├── js/app.js          ← start, state
    │   ├── js/video.js        ← video-besturing
    │   ├── js/kaart.js        ← Leaflet-kaart + bootje
    │   ├── js/info.js         ← infopaneel + foto-lightbox
    │   ├── js/geluid.js       ← geluiden aan/uit
    │   ├── js/ruststand.js    ← intro + attract-modus
    │   ├── api/locaties.php   ← JSON voor de webapp
    │   ├── media/video/oudegracht-1929.mp4
    │   ├── media/geluid/*.mp3
    │   ├── uploads/           ← foto's uit het CMS
    │   ├── img/logo-hua.svg
    │   └── vendor/leaflet/
    └── cms/                   ← beheer (achter login)
        ├── login.php
        ├── logout.php
        ├── index.php          ← overzicht plekken
        ├── locatie.php        ← plek toevoegen/bewerken
        ├── verwijder.php
        ├── teksten.php        ← intro- en colofontekst
        └── css/cms.css
```

## 5. Database (houd het bij 4 tabellen)

```sql
CREATE TABLE locaties (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  nummer        VARCHAR(5)   NOT NULL,          -- '1', '1a', '2' ...
  titel_nl      VARCHAR(100) NOT NULL,
  tekst_nl      TEXT         NOT NULL,          -- max ~45 woorden
  weetje_nl     VARCHAR(255) NULL,              -- "Wist je dat?"
  kijkvraag_nl  VARCHAR(255) NULL,              -- "Zoek het!" voor kinderen
  titel_en      VARCHAR(100) NULL,              -- wens W1
  tekst_en      TEXT NULL,
  weetje_en     VARCHAR(255) NULL,
  kijkvraag_en  VARCHAR(255) NULL,
  tijd_seconden DECIMAL(6,2) NOT NULL,          -- moment in de video
  lat           DECIMAL(9,6) NOT NULL,
  lng           DECIMAL(9,6) NOT NULL,
  is_brug       TINYINT(1)   NOT NULL DEFAULT 0, -- bruggen = grote markers
  zichtbaar     TINYINT(1)   NOT NULL DEFAULT 1,
  volgorde      INT          NOT NULL DEFAULT 0
);

CREATE TABLE afbeeldingen (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  locatie_id   INT NOT NULL,
  bestand      VARCHAR(255) NOT NULL,          -- naam in /uploads
  alt_nl       VARCHAR(255) NOT NULL,          -- verplicht (WCAG)
  alt_en       VARCHAR(255) NULL,
  bron_url     VARCHAR(255) NULL,              -- link naar hetutrechtsarchief.nl/beeld/...
  bijschrift   VARCHAR(255) NULL,              -- bv. "Maartensbrug, ca. 1900"
  volgorde     INT NOT NULL DEFAULT 0,
  FOREIGN KEY (locatie_id) REFERENCES locaties(id) ON DELETE CASCADE
);

CREATE TABLE teksten (                         -- intro, colofon, einde
  sleutel   VARCHAR(50) PRIMARY KEY,           -- 'intro', 'colofon', 'einde'
  tekst_nl  TEXT NOT NULL,
  tekst_en  TEXT NULL
);

CREATE TABLE gebruikers (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  gebruikersnaam VARCHAR(50) UNIQUE NOT NULL,
  wachtwoord VARCHAR(255) NOT NULL             -- password_hash()
);
```

## 6. Inhoud: startdata voor seed.sql

**Schrijfregels (heel belangrijk):**

- Taalniveau B1: korte zinnen van maximaal 15 woorden en gewone woorden. Moeilijke woorden leg je in dezelfde zin uit.
- Max ~45 woorden per plek. Daarnaast 1 "Wist je dat?" en 1 kijkvraag voor kinderen.
- Spreek de bezoeker aan met "je".
- Alleen feiten uit het bronmateriaal van HUA. Niets verzinnen.

⏱️ Tijden zijn schattingen op basis van stilstaande beelden uit de video (elke 4 seconden). In het CMS zit een knop "Gebruik huidige videotijd", zodat medewerkers de tijd precies goed kunnen zetten.
📍 Coördinaten komen van OpenStreetMap. Bij plekken met een * zijn ze geschat; ze zijn in het CMS te verslepen.

| Nr | Titel | Tijd | Lat, Lng |
|----|-------|------|----------|
| start | Start van de vaart | 0:00 | 52.08860, 5.12150 * |
| 1 | De Gaardbrug | 0:40 | 52.08920, 5.12117 |
| 1a | De werven en werfkelders | 0:56 | 52.08945, 5.12085 * |
| 1b | Café De Postillon | 1:04 | 52.08930, 5.12100 * |
| 1c | Lijnmarkt / Lichte Gaard | 1:12 | 52.08971, 5.12046 |
| 2 | De Maartensbrug | 1:28 | 52.09040, 5.12038 |
| 2a | De Vismarkt | 1:46 | 52.09070, 5.12035 * |
| 3 | De Kalisbrug | 1:50 | 52.09110, 5.12010 * |
| 5 | De Stadhuisbrug en het stadhuis | 2:14 | 52.09157, 5.11965 |
| einde | Onder het stadhuis door | 2:40 | 52.09166, 5.11842 * |

(Het bronmateriaal slaat nummer 4 over. Dat staat bij de vragen voor Ellen.)

### Teksten

**Intro-pop-up**

> Vaar mee over de Oudegracht!
> Het is 1929. Je zit in een bootje op de Oudegracht in Utrecht.
> 👉 Tik op een punt op de kaart om erheen te varen.
> 👀 Kijk goed: wat is hetzelfde als nu, en wat is anders?
> [ Start de vaart ]

**start – Start van de vaart**
- Tekst: Tussen de Gaardbrug en de Bezembrug ligt een bijzonder stuk Oudegracht. Je ziet oude bruggen, handelshuizen en kelders aan het water.
- Kijkvraag: Hoeveel bruggen tel jij tijdens de vaart?

**1 – De Gaardbrug**
- Tekst: De Gaardbrug heet naar de tuin van de bisschop. Zo'n tuin noemde men vroeger een 'gaard'. Vanaf deze brug zie je de gracht en de Domtoren.
- Wist je dat? Veel mensen maken hier foto's, omdat je de Domtoren zo mooi ziet.
- Kijkvraag: Zie jij de bomen langs het water?
- Beelden: E154E77CBAE1BBADE0538F04000A554F, 0B35692A2EFE5C49924AB82E3B6FEA43

**1a – De werven en werfkelders**
- Tekst: Hier ligt de straat hoog en de kade laag aan het water. Die kade heet een werf. In de kelders eronder bewaarden handelaren hun spullen. Schepen leverden alles tot aan de deur.
- Wist je dat? Zo werd de Oudegracht een belangrijke handelsroute door de stad.
- Kijkvraag: Zie je de deuren van de kelders onderaan de muur?
- Beelden: 17304FEB14DD50B580B52031DBDAE08C

**1b – Café De Postillon (Gaardbrug, Oudegracht 148)**
- Tekst: TODO: vragen aan Ellen (het bronmateriaal heeft hier alleen een foto)
- Beelden: FF48325FF02695B5E0538F04000A4889

**1c – Lijnmarkt / Lichte Gaard**
- Tekst: TODO: vragen aan Ellen (het bronmateriaal heeft hier alleen foto's)
- Beelden (kies er max. 3): B92A187339A5B6C3E0534701000ABA07, 74208D558E535B50BA7C6690258D82BD, FCC5D27D5122834BE0538F04000A363D, 914585185317B66CE0534701000A4FFB, E7B5AE826B105025BA2D34396DA909A1

**2 – De Maartensbrug**
- Tekst: Dit is de oudste brug over de Oudegracht. De eerste stenen brug kwam er in 1404. In 1906 werd hij breder gemaakt, voor het drukke verkeer en de paardentram.
- Wist je dat? Vroeger heette hij de Borchbrug. Nu is hij genoemd naar Sint-Maarten, de beschermheilige van Utrecht.
- Kijkvraag: Zie je de tram boven op de brug rijden?
- Beelden (kies er max. 3): C744769E072555D49E2E03E92DBCB604, 62665B8EA2525EC3A01EDA19075CF809, B2BD88E3DE5B2173E0534701000A486F, 9196B3E9A5CA84CCE0534701000AE217, 40B5CB65EE7835E2E0638F04000A82E2

**2a – De Vismarkt**
- Tekst: De Vismarkt is de oudste markt van Utrecht. Al eeuwenlang wordt hier vis verkocht. Daarom heet dit stuk van de gracht ook zo.
- Beelden: 72DD2DCB9BAC546FBBBCF5C1111CC735

**3 – De Kalisbrug (Visbrug)**
- Tekst: Op deze brug werd vroeger vis verkocht. De vis bleef vers in manden in het water: viskaren. Was er genoeg vis? Dan riep de stadsomroeper dat de verkoop begon.
- Wist je dat? De laatste ouderwetse viswinkel aan de Vismarkt ging pas in 1970 dicht.
- Beelden: 452C4EF2E0F15EDA9ACADF86F8E57F51, B92F162A1FAB12C0E0534701000A2676, B92C390A7BF7CB12E0534701000AB712 (de eerste staat in het bronmateriaal dubbel)

**5 – De Stadhuisbrug en het stadhuis**
- Tekst: Hier staat het stadhuis. Al sinds de 14e eeuw bestuurt de stad Utrecht vanaf deze plek. Op het plein boven het water werd belangrijk nieuws voorgelezen.
- Wist je dat? Deze brug was eerst twee bruggen: de Broodbrug en de Huidenbrug.
- Kijkvraag: Hoeveel mensen staan er op de brug te kijken?
- Beelden (kies er max. 3): AA8056D41AB75229B8D85A70192C714D, E368FFAC3A8A51798AB601A94CEAB7AE, DB73D181F47BBAE0E0538F04000AC07C, B92BB223D89518E0E0534701000A7B09

**einde – Onder het stadhuis door**
- Tekst: De boot vaart onder het stadhuis door. Hier stopt de film uit 1929. Wil je nog eens? Tik op een punt op de kaart!

**Beeld-URL:** `https://hetutrechtsarchief.nl/beeld/<CODE>`. Dit zijn webpagina's, geen afbeeldingsbestanden, en de site blokkeert automatische downloads. Werkwijze: open elke link in de browser, download de foto, verklein hem tot max. 1600 px breed (JPG/WebP) en upload hem via het CMS. Zet de link in `bron_url` en zet een korte bronvermelding in het bijschrift.

**Colofon-pop-up** (titel + korte blokjes, geen lap tekst)

> **Over deze app**
> Het Utrechts Archief is het geheugen van de stad en provincie Utrecht. Het archief bewaart bronnen over de Utrechtse geschiedenis en maakt ze voor iedereen toegankelijk.
> **De film:** Polygoon, Utrecht, zooals u het niet kent (1929). Collectie Het Utrechts Archief.
> **Gemaakt door:** Valerio en Tobias (team Lucky nr 13), Webdevelopment, Grafisch Lyceum Utrecht, voor de tentoonstelling Ontmoet de Oudegracht (2027).
> **Kaart:** © OpenStreetMap-bijdragers.
> **Geluiden:** [bronnen invullen].

## 7. De webapp (bezoekers)

### 7.1 Schermindeling (liggend digibord, 16:9)

```
┌─────────────────────────────────────────────────────────────┬──────────────────┐
│ [HUA-logo]   Vaar mee over de Oudegracht · 1929              │ [NL|EN] [🔊] [i] │
├─────────────────────────────────────────────────────────────┼──────────────────┤
│                                                             │                  │
│                                                             │   KAART          │
│                VIDEO  (± 65–70% breed)                       │   (Leaflet)      │
│                                                             │   ⛵ bootje       │
│                                                             │   ● punten       │
│                                                             ├──────────────────┤
│                                                             │  INFOPANEEL      │
│                                                             │  Titel           │
│                                                             │  Korte tekst     │
├─────────────────────────────────────────────────────────────┤  [foto][foto]    │
│ TIJDLIJN: ●───●──●──●──────●──●─●────────●────  (= minimap)  │  💡 Wist je dat? │
│ [⏮ vorige plek]   [ ▶ / ⏸ ]   [volgende plek ⏭]                │  👀 Zoek het!     │
└─────────────────────────────────────────────────────────────┴──────────────────┘
```

- De video is het grootste element. Gebruik `object-fit: contain`; de film is 4:3 (768×576).
- Rechterkolom: kaart boven, infopaneel onder.
- Portret of kleiner scherm: video bovenaan op volle breedte, kaart en info eronder (CSS grid + media query).
- Gebruik `clamp()` voor lettergroottes. Basis op het digibord is min. 22px, titels 36–48px.

### 7.2 Functies

**Synchronisatie video → kaart → info**
- Luister naar `timeupdate` (of `requestAnimationFrame` tijdens afspelen).
- De actieve plek is de laatste plek met `tijd_seconden <= currentTime`.
- Het bootje beweegt over een lijn door alle plekken, in volgorde. Tussen plek A en B rekent het de positie lineair uit op basis van de tijd (interpoleren). Geen ingewikkelde route nodig.
- Bij een nieuwe actieve plek: marker uitlichten, infopaneel vervangen (zachte fade van 200 ms) en een kort "plons"/belletje-geluid afspelen.

**Overig**
- Tik op een punt op de kaart of tijdlijn → `video.currentTime = tijd_seconden`, en de video speelt verder.
- Knoppen "vorige plek" / "volgende plek" springen naar de vorige of volgende plek.
- Tijdlijn (minimap) onder de video: een balk met bolletjes per plek en de voortgang. Tikken of slepen = spoelen.
- Foto's: max. 3 thumbnails per plek. Tik op een foto → lightbox op volledig scherm met [+] [−] zoomknoppen, pinch-zoom, bijschrift, bronvermelding en een grote [✕ Sluiten]-knop.
- Intro-pop-up bij de start (tekst uit de tabel `teksten`).
- Ruststand (attract-modus): na 90 seconden zonder aanraking:
  - pop-ups sluiten, de video speelt zonder geluid in een lus vanaf het begin, en kaart en info lopen gewoon mee (zo ziet het er levendig uit van afstand);
  - een grote, rustig pulserende melding: "Tik om mee te varen";
  - de eerste tik toont de intro-pop-up.
- Colofon-knop [i] → colofon-pop-up.
- Geluid-knop [🔊/🔇] zet de geluiden aan of uit.
- Taalknop NL | EN (wens): wisselt de teksten. Valt terug op NL als EN leeg is.

### 7.3 Touch en digibord

- Geen hover. Alle feedback via `:active` en `:focus-visible`. Gebruik pointer-events (`pointerdown`/`pointerup`), geen mouse-events.
- Knoppen minimaal 64×64 px, met minimaal 16 px ruimte ertussen.
- `touch-action: manipulation` (geen dubbel-tik-zoom). De pagina zelf mag niet zoomen of scrollen, de kaart en lightbox wel.
- `user-select: none` op knoppen. Geen rechtermuisknop-menu op de video (contextmenu voorkomen).
- Geen standaard browser-controls op de video: maak eigen grote knoppen.

### 7.4 Geluid (geen muziek!)

- `water.mp3`: zacht kabbelend water in een lus tijdens het varen (volume ~0.3).
- `aankomst.mp3`: kort belletje of scheepstoeter bij een nieuwe plek.
- `klik.mp3`: zachte tik bij knoppen.
- Bron: zelf opnemen of CC0 (bv. freesound.org met filter CC0). Zet de bron in de colofon.
- Browsers spelen geluid pas af na de eerste aanraking, dus start geluid pas na [Start de vaart].
- In de ruststand: geen geluid.

### 7.5 Video

- Bron: `reel_668688640594552.mp4` van de Notion-pagina (3:03, 768×576). Origineel staat op Facebook, maar een Facebook-embed kun je niet besturen, dus gebruik het eigen mp4-bestand.
- ⚠️ Dit bestand is VP9-video en speelt niet goed op iPad/Safari. Zet het éénmalig om naar H.264:

```
ffmpeg -i reel_668688640594552.mp4 -c:v libx264 -crf 20 -preset slow -pix_fmt yuv420p -an -movflags +faststart oudegracht-1929.mp4
```

(`-an` = zonder geluid; de app gebruikt eigen geluiden.)

- Maak ook een poster: `ffmpeg -ss 00:00:44 -i oudegracht-1929.mp4 -frames:v 1 poster.jpg`
- `<video muted playsinline preload="auto" poster="...">`

## 8. Huisstijl Het Utrechts Archief

Controleer eerst de actuele CSS van https://hetutrechtsarchief.nl/ (DevTools → kleuren en font) en neem die over. Uit de huisstijlmanual:

```css
:root {
  --hua-paars:     #010044; /* kleur 1 – hoofdkleur, extern  (RGB 1/0/68)     */
  --hua-goud:      #B2910A; /* kleur 2 – groenbeige, extern  (RGB 178/145/10) */
  --hua-rood:      #EE2D27; /* kleur 3 – rood               (RGB 238/45/39)  */
  --hua-groen:     #008899; /* kleur 4 – groen              (RGB 0/136/153)  */
  --wit:           #FFFFFF;
  --achtergrond:   #F5F3EE; /* licht, rustig */
  --tekst:         #010044;
}
```

- Externe kleurcombinatie: paars + goud. Gebruik rood en groen niet als hoofdkleur.
- Contrast: goud op wit haalt WCAG AA niet voor gewone tekst. Gebruik goud alleen voor vlakken, lijnen en grote koppen op paars. Tekst wordt paars op licht of wit op paars.
- Lettertype: Berthold Akzidenz Grotesk (betaald). Gebruik het font van de website, of anders `font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;`.
- Stijlelement: de schuine streepjes / / / / / (bv. als decoratieve lijn boven titels).
- Logo: download het van de website (SVG of PNG) naar `img/logo-hua.svg`. Plaats het linksboven en wijzig het niet.

## 9. Toegankelijkheid (WCAG 2.1 AA) – checklist voor de code

- [ ] `lang="nl"` op `<html>`, en aanpassen bij het wisselen van taal.
- [ ] Contrast tekst min. 4.5:1, grote tekst en iconen min. 3:1.
- [ ] Alles bedienbaar met toetsenbord (Tab, Enter, Spatie, Esc sluit pop-ups, pijltjes = vorige/volgende plek).
- [ ] Zichtbare focus-stijl (`:focus-visible`, dikke gouden rand).
- [ ] Pop-ups: `<dialog>` met `aria-modal`, de focus gaat naar de pop-up en daarna terug.
- [ ] Iconknoppen hebben `aria-label` ("Geluid uit", "Volgende plek").
- [ ] Infopaneel in een `aria-live="polite"`-gebied, zodat schermlezers nieuwe plekken melden.
- [ ] Alle foto's hebben alt-tekst (verplicht veld in het CMS).
- [ ] De video heeft geen gesproken tekst. De teksten per plek zijn het tekstalternatief. Zet onder de video een korte omschrijving en een link "Lees alle plekken als tekst" (een lijst met alle plekken).
- [ ] `prefers-reduced-motion`: geen fades of pulserende animaties.
- [ ] Geen informatie alleen via kleur (actieve marker = kleur én groter én label).
- [ ] Niets knippert meer dan 3× per seconde.
- [ ] Het CMS is ook toegankelijk: labels bij elk veld en duidelijke foutmeldingen naast het veld.

## 10. Het CMS

**Doel:** een HUA-medewerker zonder technische kennis kan binnen 5 minuten een plek aanpassen.

### Schermen

1. **Inloggen.** Gebruikersnaam + wachtwoord. Bij fout: "Gebruikersnaam of wachtwoord klopt niet."
2. **Overzicht plekken.** Een tabel met nr, titel, tijd (mm:ss), zichtbaar ja/nee en de knoppen [Bewerken] [Verwijderen]. Bovenaan: [+ Nieuwe plek].
3. **Plek bewerken** (één pagina, van boven naar beneden):
   - Titel, tekst (met een woordenteller die oranje wordt boven de 45 woorden), "Wist je dat?" en kijkvraag. Tabjes NL / EN.
   - Videotijd instellen: een kleine videospeler + knop [Gebruik huidige videotijd] die het tijdveld invult. Het veld toont mm:ss.
   - Plaats op de kaart: een kleine Leaflet-kaart met een sleepbare marker. Lat/lng worden automatisch ingevuld.
   - Foto's: uploaden (JPG/PNG/WebP, max. 5 MB), met verplichte alt-tekst, een bijschrift en een bronlink. Volgorde aanpassen met [↑] [↓] en verwijderen met [🗑].
   - Vinkje Zichtbaar in de app.
   - Knoppen [Opslaan] en [Annuleren]. Na opslaan: een groene melding "Opgeslagen ✓".
4. **Teksten.** Intro, colofon en eindtekst bewerken.
5. **[Bekijk de app]**-knop in de bovenbalk (opent de webapp in een nieuw tabblad).

### Veiligheid (simpel maar goed)

- `password_hash()` / `password_verify()`. Na inloggen `session_regenerate_id(true)`.
- Elke CMS-pagina begint met `require 'includes/auth.php';` (redirect naar login).
- Alle SQL via PDO prepared statements.
- Alle output via `e()` = `htmlspecialchars($x, ENT_QUOTES, 'UTF-8')`.
- CSRF-token in elk formulier. Verwijderen gaat alleen via POST, met een bevestigingsvraag.
- Uploads: controleer de MIME-type met `finfo`, maximale grootte en een nieuwe willekeurige bestandsnaam. In `uploads/` staat een `.htaccess` die PHP-uitvoering blokkeert.
- `config.php` staat in `.gitignore`. Maak een seed met één gebruiker en zeg in de README dat het wachtwoord na installatie moet worden gewijzigd.
- Foutmeldingen in normale taal, geen PHP-fouten op het scherm (`display_errors = Off` online).

## 11. API

`GET src/public/api/locaties.php?taal=nl` geeft het volgende terug:

```json
{
  "teksten": { "intro": "...", "colofon": "...", "einde": "..." },
  "locaties": [
    { "id": 2, "nummer": "1", "titel": "De Gaardbrug", "tekst": "...",
      "weetje": "...", "kijkvraag": "...", "tijd": 40, "lat": 52.0892, "lng": 5.12117,
      "isBrug": true,
      "afbeeldingen": [ { "src": "uploads/ab12.jpg", "alt": "...", "bijschrift": "...", "bron": "https://..." } ] }
  ]
}
```

- Alleen `zichtbaar = 1`, gesorteerd op `tijd_seconden`.
- De webapp laat bij een fout een vriendelijke melding zien: "De informatie kan nu niet geladen worden." De video blijft wel werken.

## 12. Testrapport (simpel!)

Maak `docs/testrapport.md` met alleen dit:

- Kopje: project, namen, datum, geteste apparaten en browsers (bv. digibord/groot touchscherm, iPad Safari, Android Chrome, laptop Chrome/Firefox/Edge).
- Eén tabel met ± 15 tests:

| Nr | Wat test je? | Verwacht resultaat | Resultaat (✅/❌) | Opmerking / opgelost? |
|----|--------------|--------------------|-------------------|-----------------------|
| 1 | Intro-pop-up verschijnt en sluit met de knop | Pop-up weg, video start | | |
| 2 | Video speelt; bootje beweegt mee op de kaart | Bootje volgt de route | | |
| 3 | Info wisselt automatisch bij een nieuwe plek | Juiste titel en foto's | | |
| 4 | Tik op een punt op de kaart | Video springt naar de juiste plek | | |
| 5 | Vorige/volgende plek-knoppen | Springt goed, ook bij begin/einde | | |
| 6 | Foto openen, in- en uitzoomen, sluiten | Werkt met tik én pinch | | |
| 7 | 90 sec niets doen | Ruststand start, zonder geluid | | |
| 8 | Geluid aan/uit | Geluid stopt en start | | |
| 9 | Colofon-pop-up | Logo, makers en bronnen zichtbaar | | |
| 10 | Bediening met alleen toetsenbord | Alles bereikbaar, focus zichtbaar | | |
| 11 | Contrast en WAVE/Lighthouse-check | Geen contrastfouten, score ≥ 90 | | |
| 12 | CMS: inloggen met fout wachtwoord | Nette foutmelding | | |
| 13 | CMS: plek bewerken + tijd via knop | Wijziging direct zichtbaar in de app | | |
| 14 | CMS: foto uploaden (ook een .php-bestand proberen) | Foto ok, .php geweigerd | | |
| 15 | CMS: `<script>alert('hoi')</script>` invullen als titel | Wordt als tekst getoond, geen pop-up | | |
| 16 | Andere schermformaten (portret, laptop) | Alles bruikbaar, niets valt weg | | |

- Conclusie in 3 tot 5 zinnen: wat werkte, wat is verbeterd en wat nog niet.

## 13. Stappenplan (6 dagen tot de presentatie)

Commit na elke stap met een duidelijk Nederlands bericht, bv. `feat: bootje beweegt mee op kaart`. Valerio en Tobias pushen elke werkdag, omdat de commitgeschiedenis telt als logboek.

| Stap | Wat | Dag |
|------|-----|-----|
| 1 | Repo-structuur, README-skelet, .gitignore, schema.sql + seed.sql met de data uit hoofdstuk 6 | 1 |
| 2 | Video omzetten (ffmpeg), index.html met layout (video groot + kaart + info), huisstijl-CSS | 1 |
| 3 | api/locaties.php + webapp laadt de data | 2 |
| 4 | Leaflet-kaart, markers, bootje dat meebeweegt, infopaneel dat wisselt | 2 |
| 5 | Tik op marker/tijdlijn = spoelen, vorige/volgende-knoppen | 2–3 |
| 6 | Intro-pop-up, colofon, foto-lightbox met zoom | 3 |
| 7 | CMS: login, overzicht, plek bewerken (tijdknop + sleepbare marker), foto-upload, teksten | 3–4 |
| 8 | Geluiden, ruststand, toegankelijkheid (hoofdstuk 9) | 4 |
| 9 | Archieffoto's downloaden en uploaden via het CMS, tijden precies afstellen | 5 |
| 10 | Testen op touchscherm/iPad, testrapport invullen, bugs oplossen, online zetten | 5 |
| 11 | (Wens) Engelse teksten | als er tijd is |
| 12 | Demovideo opnemen (webapp + CMS) en presentatie voorbereiden | 6 |

## 14. Klaar als… (afvinklijst richting de rubric)

- [ ] De video staat groot in beeld, de kaart loopt live mee en de info wisselt automatisch.
- [ ] Een punt aantikken op de kaart of tijdlijn spoelt de video naar die plek.
- [ ] Foto's openen groot en zijn in te zoomen.
- [ ] Intro-pop-up, ruststand, colofon met logo en geluid aan/uit werken.
- [ ] De huisstijl van HUA is herkenbaar (paars/goud, logo, schuine streepjes).
- [ ] Werkt met touch, zonder hover, op een groot scherm én op een iPad.
- [ ] WCAG-checklist (hoofdstuk 9) is afgevinkt.
- [ ] In het CMS kan een niet-technische medewerker plekken, teksten, tijden, kaartpunten en foto's beheren.
- [ ] Veilig: prepared statements, escaping, CSRF, gecontroleerde uploads.
- [ ] README met installatiestappen, docs/testrapport.md ingevuld, dagelijkse commits.

## 15. Open vragen voor Ellen Blom (niet door de AI op te lossen)

1. Het bronmateriaal slaat nummer 4 over (3 Kalisbrug → 5 Stadhuisbrug). Ontbreekt er een plek, of is het een typfout?
2. Bij 1b Café De Postillon en 1c Lijnmarkt / Lichte Gaard staan alleen foto's en geen tekst. Komt die tekst nog?
3. De briefing zegt dat de film loopt "tot de Bezembrug", het bronmateriaal zegt "eindigt bij het stadhuis". Mogen wij het einde "onder het stadhuis door, richting Bezembrug" noemen?
4. Bij de Kalisbrug staat één beeldlink dubbel. Hoort daar een andere foto?
5. Mogen we de archieffoto's en de film zonder beperking in de app gebruiken, en welke bronvermelding willen jullie?
6. Wat voor digibord is het (formaat, resolutie, browser)? Is er internet voor de kaarttegels?
7. Mogen er geluiden hardop klinken in de tentoonstellingsruimte, of liever standaard zacht?
