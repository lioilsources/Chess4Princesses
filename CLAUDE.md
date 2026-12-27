# PrincessChess (Chess4Princesses)

<!-- Max 80 řádků. Co se nevejde, jde do docs/ a sem jeden odkaz. Veřejné repo: žádné LAN IP, domovské cesty, ID. -->

## Účel
Flutter app (iOS + Android) that teaches a 5-year-old chess through story lessons, mini-games and battle animations between character armies. Offline, no ads, no third-party trackers; anonymous usage statistics via `ol1n_telemetry` → `docs/telemetry.md`. Not a kids app (Play 13+, no App Store Kids category).

## Build a test
```
flutter pub get
flutter analyze --no-fatal-infos && flutter test && dart run tool/lesson_lint.dart && dart run tool/games_lint.dart   # what CI runs, gate before push
python3 tool/pack_sheet.py check    # battle atlases (needs Pillow)
dart run tool/voice_lines.dart      # list spoken lines → assets/voice/lines.json
```
Voice clips are generated on SPARK through the broker (`sparkctl exec … -- python3 tool/voice_gen.py`, see README).

## Mapa
- `lib/app/` router, providers, app shell
- `lib/core/` chess rules, bots, lessons (engine, solver, lint), progress, armies, voice, liveops, telemetry (dictionary = `docs/telemetry.md`, test keeps them equal)
- `lib/core/games/` PGN, game records, moments, library (famous games) → `Prompts/05-SLAVNE_PARTIE_PLAN.md`, `docs/games_schema.md`; data in `data/games/`, built by `tool/games/build.dart`
- `lib/features/` map, lesson, board, battle (Flame), army, games (hall, replay, live mode → `Prompts/06-ZIVY_PRENOS_PLAN.md`), settings
- `feed/` live relay (Cloudflare Worker) → `docs/feed.md`; local stand-in `dart run tool/fake_feed.dart`
- `assets/lessons/` lesson YAML → `docs/lesson_schema.md`; `assets/armies/`, `assets/voice/`
- `tool/` lesson lint, atlas packer, voice and sound generators; `tool/art/` ComfyUI art pipeline
- `Prompts/` plans and handoffs; `docs/` decisions, credits, release

## Invarianty
- Every lesson must stay solvable with reachable par (`tool/lesson_lint.dart`, CI).
- Voice clip key is a hash of the text: editing a line leaves its clip missing and `flutter test` fails until regenerated.
- No third-party brands: armies are original archetypes.

## Kam dál
`README.md`, `docs/DECISIONS.md`, `docs/release.md`, `Prompts/`
