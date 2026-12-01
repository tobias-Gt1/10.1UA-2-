-- =====================================================================
-- Vaar mee over de Oudegracht (1929) – databaseschema
-- Team Lucky nr 13 (Valerio & Tobias)
--
-- Gebruik: importeer dit bestand eerst (bv. in HeidiSQL of phpMyAdmin),
-- daarna seed.sql. Let op: bestaande tabellen worden eerst verwijderd!
-- =====================================================================

-- utf8mb4 is nodig voor emoji's (👉 👀) in de teksten
CREATE DATABASE IF NOT EXISTS oudegracht
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE oudegracht;

-- Eerst afbeeldingen weggooien, want die verwijst naar locaties
DROP TABLE IF EXISTS afbeeldingen;
DROP TABLE IF EXISTS locaties;
DROP TABLE IF EXISTS teksten;
DROP TABLE IF EXISTS gebruikers;

-- Plekken langs de route (één rij = één punt op de kaart)
CREATE TABLE locaties (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  nummer        VARCHAR(5)   NOT NULL,           -- '1', '1a', '2', 'start' ...
  titel_nl      VARCHAR(100) NOT NULL,
  tekst_nl      TEXT         NOT NULL,           -- max ~45 woorden
  weetje_nl     VARCHAR(255) NULL,               -- "Wist je dat?"
  kijkvraag_nl  VARCHAR(255) NULL,               -- "Zoek het!" voor kinderen
  titel_en      VARCHAR(100) NULL,               -- wens W1: Engels
  tekst_en      TEXT         NULL,
  weetje_en     VARCHAR(255) NULL,
  kijkvraag_en  VARCHAR(255) NULL,
  tijd_seconden DECIMAL(6,2) NOT NULL,           -- moment in de video
  lat           DECIMAL(9,6) NOT NULL,
  lng           DECIMAL(9,6) NOT NULL,
  is_brug       TINYINT(1)   NOT NULL DEFAULT 0, -- bruggen = grote markers
  zichtbaar     TINYINT(1)   NOT NULL DEFAULT 1,
  volgorde      INT          NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Archieffoto's per plek (bestanden staan in src/public/uploads/)
CREATE TABLE afbeeldingen (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  locatie_id   INT          NOT NULL,
  bestand      VARCHAR(255) NOT NULL,            -- bestandsnaam in /uploads
  alt_nl       VARCHAR(255) NOT NULL,            -- verplicht (WCAG)
  alt_en       VARCHAR(255) NULL,
  bron_url     VARCHAR(255) NULL,                -- link naar hetutrechtsarchief.nl/beeld/...
  bijschrift   VARCHAR(255) NULL,                -- bv. "Maartensbrug, ca. 1900"
  volgorde     INT          NOT NULL DEFAULT 0,
  FOREIGN KEY (locatie_id) REFERENCES locaties(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Losse teksten: intro, colofon, einde
CREATE TABLE teksten (
  sleutel   VARCHAR(50) PRIMARY KEY,             -- 'intro', 'colofon', 'einde'
  tekst_nl  TEXT NOT NULL,
  tekst_en  TEXT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Medewerkers die in het CMS mogen inloggen
CREATE TABLE gebruikers (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  gebruikersnaam VARCHAR(50)  UNIQUE NOT NULL,
  wachtwoord     VARCHAR(255) NOT NULL           -- hash van password_hash()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
