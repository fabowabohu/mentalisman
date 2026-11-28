# How to become mental

Übungs-App (Android/iOS, Repo/Package `mentalisman`) für Mentalismus-Künstler. Version 1 enthält drei
mathematische Übungen: **Magisches Quadrat**, **A Day for Any Date** und
**Blitzrechnen**. Konzept: `Entwurf_Rechen-App.pdf` (Projektdateien).

## Stack

- Flutter (stable, ≥ 3.47), Dart ≥ 3.13; UI über `material_ui` / `cupertino_ui` (Nachfolger von `package:flutter/material.dart`)
- i18n: `flutter gen-l10n`, ARB-Dateien in `lib/l10n/` (de, en, fr, es; Vorlage `app_en.arb`)
- Navigation: `go_router` · State: `flutter_riverpod` · Persistenz: `shared_preferences`

## Setup

Bundle-ID: `de.fabowabohu.howtobecomemental` · Anzeigename: „How to become mental“

Die Plattformordner sind noch nicht eingecheckt. Einmalig erzeugen (setzt Bundle-ID und Anzeigenamen):

```sh
tool/create_platforms.sh
flutter pub get
flutter run
```

## Debug-APK ohne lokales Setup

Der CI-Job `build-apk` baut bei jedem Push eine Debug-APK. Download: GitHub → Actions → Lauf auswählen → Artifacts (14 Tage verfügbar). Installation per Sideload ("Unbekannte Quellen" erlauben).

## Checks

```sh
flutter gen-l10n
flutter analyze
flutter test
```

## Struktur

```
lib/
  main.dart                 Einstieg, lädt SharedPreferences
  l10n/                     ARB-Dateien (generierter Code ist gitignored)
  src/app/                  MaterialApp, Router
  src/onboarding/           Sprachwahl beim ersten Start
  src/home/                 Home mit den drei Übungskacheln
  src/exercises/common/     Timer, Statistik, gemeinsame Widgets
  src/exercises/magic_square/  Magisches Quadrat (Logik + Screen)
  src/exercises/day_for_date/  A Day for Any Date (Logik + Screen)
  src/exercises/mental_math/   Blitzrechnen (Logik + Screen)
  src/settings/             Einstellungen, Sprache, About, Copyright
```
