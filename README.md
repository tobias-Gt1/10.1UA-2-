# Vaar mee over de Oudegracht (1929)

Interactieve webapp voor een touch-digibord in de tentoonstelling **Ontmoet de Oudegracht** (Het Utrechts Archief, 2027).
Je ziet een film uit 1929, gefilmd vanaf een bootje op de Oudegracht. Een kaart ernaast loopt live mee, en bij elke plek verschijnen korte info en archieffoto's.
Met een eenvoudig CMS kunnen medewerkers van HUA de plekken, teksten, tijden en foto's beheren.

> Status: in ontwikkeling (stap 1 van het stappenplan in [docs/MASTER_PROMPT.md](docs/MASTER_PROMPT.md)).

## Techniek

- HTML, CSS en vanilla JavaScript (geen frameworks, geen build-stap)
- PHP 8 met PDO en MySQL / MariaDB
- Leaflet 1.9.4 + OpenStreetMap voor de kaart

## Installatie (lokaal)

1. Zet de map in de webroot van Laragon (`C:\laragon\www\`) of XAMPP (`C:\xampp\htdocs\`).
2. Start Apache en MySQL.
3. Importeer de database (bv. in HeidiSQL of phpMyAdmin), in deze volgorde:
   1. `database/schema.sql` – maakt de database `oudegracht` en de tabellen
   2. `database/seed.sql` – vult de plekken, teksten en één gebruiker
4. Kopieer `src/config.example.php` naar `src/config.php` en vul je databasegegevens in.
5. Open de app: `http://localhost/<mapnaam>/src/public/`
6. Open het CMS: `http://localhost/<mapnaam>/src/cms/`

### Inloggen in het CMS

| Gebruikersnaam | Wachtwoord |
|----------------|------------|
| `beheer` | `Oudegracht2027!` |

> ⚠️ **Wijzig dit wachtwoord direct na de installatie**, zeker als de app online staat.

## Online zetten

- Zet in `src/config.php` `DEBUG` op `false`, zodat bezoekers geen PHP-fouten zien.
- Controleer dat `src/public/uploads/.htaccess` mee is geüpload (blokkeert scripts in de uploadmap).

## Mappen

| Map | Inhoud |
|-----|--------|
| `database/` | `schema.sql` (tabellen) en `seed.sql` (startinhoud) |
| `docs/` | masterprompt, testrapport en projectdocumenten |
| `src/public/` | de webapp voor bezoekers |
| `src/cms/` | het beheer (achter login) |
| `src/includes/` | gedeelde PHP-bestanden (database, login, hulpfuncties) |

## Makers

Valerio en Tobias – team Lucky nr 13
Webdevelopment, Grafisch Lyceum Utrecht
In opdracht van Het Utrechts Archief (contactpersoon: Ellen Blom)

## Bronnen

- Film: Polygoon, *Utrecht, zooals u het niet kent* (1929). Collectie Het Utrechts Archief.
- Kaart: © OpenStreetMap-bijdragers.
- Geluiden: TODO: bronnen invullen.
