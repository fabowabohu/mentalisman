# How to become mental

Übungs-App (Android/iOS, Repo/Package `mentalisman`) für Mentalismus-Künstler. Version 1 enthält drei
mathematische Übungen: **Magisches Quadrat**, **A Day for Any Date** und
**Blitzrechnen**. Konzept: `Entwurf_Rechen-App.pdf` (Projektdateien).

## Stack

- Flutter (stable, ≥ 3.35), Dart ≥ 3.9
- i18n: `flutter gen-l10n`, ARB-Dateien in `lib/l10n/` (de, en, fr, es; Vorlage `app_en.arb`)
- Navigation: `go_router` · State: `flutter_riverpod` · Persistenz: `shared_preferences`

## Setup

Die Plattformordner sind noch nicht eingecheckt. Einmalig erzeugen:

```sh
flutter create --org de.fabowabohu --project-name mentalisman --platforms android,ios .
flutter pub get
flutter run
```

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
  src/exercises/            Übungen (derzeit Platzhalter)
  src/settings/             Einstellungen, Sprache, About, Copyright
```
