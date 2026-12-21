# Let's Get Mental

Trainings-App als Webapp (PWA; Repo/Package `mentalisman`) für Mentalist*innen, nach dem Lastenheft
(`Lastenheft_LGM.docx`). Sechs Trainingsbereiche, jeweils mit **Lernen** (Erklärung) und
**Trainieren**. Umgesetzt: **Magisches Quadrat**, **Kalenderrechnen** (A Day for Any Date),
**Blitzrechnen**, **Rösselsprung**. Geplant und auf der Startseite als „Demnächst“: Riesengedächtnis,
Zahlen- und Kartensequenzen.

## Stack

- Flutter (stable, ≥ 3.47), Dart ≥ 3.13; UI über `material_ui` / `cupertino_ui` (Nachfolger von `package:flutter/material.dart`)
- i18n: `flutter gen-l10n`, ARB-Dateien in `lib/l10n/` (de, en, fr, es; Vorlage `app_en.arb`)
- Navigation: `go_router` · State: `flutter_riverpod` · Einstellungen: `shared_preferences`
- Ergebnisse: SQLite über `drift` (`lib/src/results/`) · Erklärtexte: Markdown (`flutter_markdown_plus`)

## Setup

```sh
flutter pub get
tool/fetch_web_assets.sh          # sqlite3.wasm + drift_worker.js für drift im Browser
flutter run -d chrome
```

## Deployment

Der Workflow `pages.yml` baut bei jedem Push auf `main` die Web-Version und veröffentlicht sie auf
GitHub Pages: https://fabowabohu.github.io/mentalisman/ (einmalig: Settings → Pages → Source
„GitHub Actions“). Installieren: im Browser öffnen und zum Startbildschirm hinzufügen (iPhone: Safari →
Teilen → „Zum Home-Bildschirm“).

Release-Build lokal wie in CI:

```sh
flutter build web --base-href /mentalisman/ --no-web-resources-cdn
tool/finalize_web_build.sh        # Offline-Cache (build/web/sw.js)
```

Hinweise: Flutters eigener Service Worker ist ein Stub, Offline übernimmt `web/sw.js` (auf localhost
nicht registriert, zum Testen z. B. über 127.0.0.2 aufrufen). Eine neue Version wartet im Hintergrund,
bis der Hinweis „Neue Version verfügbar“ (`web/index.html`) angetippt wird; automatisch neu geladen
wird nie. Im Web ist `int` ein JS-Double (exakt bis 2^53 − 1); die 4. und 5. Wurzel mit
4-stelligem Ergebnis sind deshalb gesperrt.

## Checks

```sh
flutter gen-l10n
flutter analyze
flutter test
```

Nach Änderungen an `lib/src/results/database.dart` den generierten Code neu erzeugen und mit einchecken:

```sh
dart run build_runner build
```

## Neues Trainingsmodul

1. Ordner `lib/src/exercises/<id>/` mit Logik und Trainings-Widget.
2. Eintrag in `lib/src/modules/module_registry.dart` (`trainer` setzen; ohne `trainer` erscheint das Modul als „Demnächst“).
3. Erklärtexte `assets/learn/<id>/{de,en,fr,es}.md` und den Ordner in `pubspec.yaml` unter `assets` eintragen.
4. Ergebnisse über `ResultRepository.record` schreiben (`variant` für Bestzeiten je Schwierigkeit, `metrics` für modulspezifische Werte).

## Struktur

```
lib/
  main.dart                 Einstieg, lädt SharedPreferences, öffnet die Datenbank
  l10n/                     ARB-Dateien (generierter Code ist gitignored)
  src/app/                  MaterialApp, Router
  src/onboarding/           Sprachwahl beim ersten Start
  src/home/                 Startseite, Kacheln nach Kategorie
  src/modules/              TrainingModule, Registry, Modulseite (Lernen/Trainieren)
  src/results/              Ergebnis-Datenbank (drift), Statistik, Bestzeiten
  src/exercises/common/     Timer, gemeinsame Widgets
  src/exercises/magic_square/  Magisches Quadrat (Logik + Screen)
  src/exercises/day_for_date/  Kalenderrechnen (Logik + Screen)
  src/exercises/mental_math/   Blitzrechnen (Logik + Screen)
  src/exercises/knights_tour/  Rösselsprung (Logik + Screen)
  src/settings/             Einstellungen, Sprache, About, Copyright
assets/learn/<id>/<lang>.md Erklärtexte je Modul und Sprache
```
