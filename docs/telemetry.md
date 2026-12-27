# Anonymous usage statistics

PrincessChess sends a small set of anonymous usage events through
[`ol1n_telemetry`](https://github.com/lioilsources/Ol1nTelemetry) so the
owner can see whether new players reach their first finished lesson, which
lessons are abandoned, whether famous and live games are watched to the end,
and when players stop. Decided 27. 12. 2026 (Olin: telemetry in every live
app; the app is no longer a kids app, "nechci dětské appky").

This file is the **event dictionary**: the constant `princessChessDictionary`
(`lib/core/telemetry/telemetry.dart`) and this document list exactly the
same events and properties, and `test/telemetry_test.dart` fails when they
drift apart.

Adding an event or a property is a change to the privacy policy
(`docs/privacy.html`) and to the store privacy answers (`docs/play_console.md`,
`docs/release.md`). Ask the owner first, and change the dictionary at most
once per release.

## Rules

The rules of `ol1n_telemetry` apply unchanged (see its README):

- **No persistent identifier.** No install, device or advertising id. Each
  session gets a random 128-bit id that lives in memory; unsent events in the
  offline queue carry it and are deleted once sent.
- **Cohorts are computed on the device.** Only bands leave it.
- **Only enums, bands and numbers.** No free text, no lesson or game ids
  (only module and lesson numbers), no names of players or tournaments, no
  device model.
- **No key, no network.** Without `TELEMETRY_KEY` and an `https`
  `TELEMETRY_HOST` nothing is recorded or sent, and the settings switch is
  hidden. Local builds, forks and tests are silent.
- **The app never waits**, **off wipes the queue at once** (Settings →
  Anonymous statistics), and **measuring never steers the app**: nothing
  reads anything back.
- The queue lives in the app's own `shared_preferences` under `telemetry_*`
  keys (`PrefsTelemetryStore`).
- `ol1n_liveops` reports through `meter: Telemetry.track` (`core_action`,
  `store_review_link`); it has no own network for statistics.

## Screens

Every GoRoute in `lib/app/app.dart` has a `name:`; `kScreenRoutes` maps it
to a screen: `map`, `module`, `lesson`, `army`, `battle`, `hall`, `shelf`
(any Hall shelf: golden board, matches, women, challengers, a group),
`replay` (a famous game), `live`, `live_round`, `live_game`, `settings`.
Path values (lesson ids, game ids, tournaments) never leave the device.

## Activation

The first lesson finished on this install (`lesson_end` with `result: ok`).

## Features

| Feature | When |
|---|---|
| `battles_off` | battles on captures switched off in Settings |
| `classic_pieces` | classic chess pieces switched on in Settings |
| `army_pick` | an army chosen (mine or rival) |
| `live_on` | "games from the internet" switched on in the Hall |
| `chronicle` | the chronicle (parent) view opened in a replay or live game |

## No purchases

PrincessChess has no in-app purchases, no store and no paywall, so there is
no `purchase_*` flow and no `locked_tap`; `paywall_view` comes with the
shared LiveOps dictionary and is never sent.

## Common properties

Sent with every event.

| Property | Type | Values |
|---|---|---|
| `app_version` | enum | the release version (`--dart-define=APP_VERSION`, the tag); `0.0.0` in local builds |
| `platform` | enum | `ios`, `android`, `macos`, `windows`, `linux`, `other` |
| `lang` | enum | `ar`, `bn`, `ca`, `cs`, `da`, `de`, `el`, `en`, `es`, `fi`, `fr`, `gu`, `he`, `hi`, `hr`, `hu`, `id`, `it`, `ja`, `kn`, `ko`, `ml`, `mr`, `ms`, `nb`, `nl`, `or`, `pa`, `pl`, `pt`, `pt_BR`, `pt_PT`, `ro`, `ru`, `sk`, `sl`, `sv`, `ta`, `te`, `th`, `tr`, `uk`, `ur`, `vi`, `zh`, `zh_Hant` |
| `session_band` | enum | `1`, `2`, `3-5`, `6-10`, `11+` |
| `days_band` | enum | `0`, `1`, `2-6`, `7-29`, `30+`, `pre` |
| `first_session` | bool | yes/no |
| `tester` | bool | yes/no |

## Events

### `app_open`

Cold start, or a new session after more than 30 minutes in the background. `day_first` / `week_first` / `month_first` give DAU, WAU and MAU without any id; `install_week` and `day_index` (only with `day_first`) give retention cohorts. `campaign` is not sent by PrincessChess.

| Property | Type | Values |
|---|---|---|
| `start` | enum | `cold`, `resume` |
| `session_band_first` | bool | yes/no |
| `days_band_first` | bool | yes/no |
| `day_first` | bool | yes/no |
| `week_first` | bool | yes/no |
| `month_first` | bool | yes/no |
| `install_week` | int | optional, 0–10000 |
| `day_index` | int | optional, 0–400 |
| `campaign` | campaign | optional, `^[a-z0-9-]{1,24}$` |

### `screen_view`

A screen appeared (named GoRoute, see Screens).

| Property | Type | Values |
|---|---|---|
| `screen` | enum | `map`, `module`, `lesson`, `army`, `battle`, `hall`, `shelf`, `replay`, `live`, `live_round`, `live_game`, `settings`, `other` |
| `prev` | enum | `map`, `module`, `lesson`, `army`, `battle`, `hall`, `shelf`, `replay`, `live`, `live_round`, `live_game`, `settings`, `other`, `none` |

### `screen_leave`

A screen was left: foreground seconds and app events during the stay.

| Property | Type | Values |
|---|---|---|
| `screen` | enum | `map`, `module`, `lesson`, `army`, `battle`, `hall`, `shelf`, `replay`, `live`, `live_round`, `live_game`, `settings`, `other` |
| `secs` | int | 0–86400 |
| `actions` | int | 0–100000 |

### `session_pause`

The app went to the background or is closing. Sent at once.

| Property | Type | Values |
|---|---|---|
| `active_secs` | int | 0–86400 |
| `screen` | enum | `map`, `module`, `lesson`, `army`, `battle`, `hall`, `shelf`, `replay`, `live`, `live_round`, `live_game`, `settings`, `other`, `none` |
| `screen_secs` | int | 0–86400 |

### `activation`

The first lesson finished on this install. Once per install; `secs` since this session's `app_open`.

| Property | Type | Values |
|---|---|---|
| `secs` | int | 0–86400 |

### `feature_use`

The first use of a feature in a session (see Features).

| Property | Type | Values |
|---|---|---|
| `feature` | enum | `battles_off`, `classic_pieces`, `army_pick`, `live_on`, `chronicle` |

### `feature_snapshot`

After `app_open` of the 3rd, 6th and 11th session: which features this install has ever used.

| Property | Type | Values |
|---|---|---|
| `f_battles_off` | bool | yes/no |
| `f_classic_pieces` | bool | yes/no |
| `f_army_pick` | bool | yes/no |
| `f_live_on` | bool | yes/no |
| `f_chronicle` | bool | yes/no |
| `features_used` | int | 0–5 |

### `core_action`

A lesson finished (sent by `ol1n_liveops` with `Ol1nLiveOps.coreAction`). Counts towards the review rules.

| Property | Type | Values |
|---|---|---|
| `action` | enum | `lesson_completed` |

### `paywall_view`

Part of the shared LiveOps dictionary. PrincessChess has no paywall and no purchases, so it is never sent.

| Property | Type | Values |
|---|---|---|

### `store_review_link`

"Rate the app" in Settings opened the store page (after the parent gate). Sent by `ol1n_liveops`.

| Property | Type | Values |
|---|---|---|

### `lesson_start`

A lesson screen opened, or a lesson started again from its finished card. `module` is the module number, `lesson` the lesson number in it (from ids like `m02_l03`), `again` = the lesson already had stars.

| Property | Type | Values |
|---|---|---|
| `module` | int | 0–99 |
| `lesson` | int | 0–99 |
| `again` | bool | yes/no |

### `lesson_end`

The lesson ended: `ok` (all tasks done), `cancel` (the screen closed before the end), `background` (the app went away mid-lesson and the process never came back; parked by the package). `error` exists in every flow and is unused. `stars` is 0 unless `ok`; `tasks_done` = tasks won.

| Property | Type | Values |
|---|---|---|
| `result` | enum | `ok`, `cancel`, `error`, `background` |
| `secs` | int | 0–86400 |
| `module` | int | 0–99 |
| `lesson` | int | 0–99 |
| `stars` | int | 0–3 |
| `tasks_done` | int | 0–99 |

### `watch_start`

A famous game (`library`, Hall of champions) or a live game (`live`) started on screen.

| Property | Type | Values |
|---|---|---|
| `kind` | enum | `library`, `live` |

### `watch_end`

Watching ended: `ok` once the game was played to its last move (the sticker), `cancel` if the screen closed before, `background` if the app never came back. `error` is unused.

| Property | Type | Values |
|---|---|---|
| `result` | enum | `ok`, `cancel`, `error`, `background` |
| `secs` | int | 0–86400 |
| `kind` | enum | `library`, `live` |

## Reading the data

`store-metrics report princesschess` on JODA (tester builds excluded).

1. First-session funnel: `app_open` → `lesson_start` → `activation` → second
   session (`session_band_first` with band `2`).
2. Hard lessons: `lesson_end` by `module` / `lesson` and `result`
   (`cancel` rate, `tasks_done`, `secs`), split by `again`.
3. Famous and live games: `watch_end` by `kind` and `result`.
4. Where sessions end: the last `session_pause` per session by `screen`.
5. Feature adoption: `feature_snapshot` at the 6th and 11th session.

## Build and checking by hand

| `--dart-define` | Meaning |
|---|---|
| `TELEMETRY_KEY` | the app key at the receiver; empty → nothing is sent |
| `TELEMETRY_HOST` | the receiver, `https`; empty → nothing is sent |
| `TELEMETRY_DEBUG` | `true` prints events to the console instead of sending them |
| `TESTER` | `true` marks the build as a tester build |

The release workflows (`release-ios`, `release-android`) pass the key and
host from the GitHub secrets of the same names; an absent secret makes a
silent build. The key and the receiver address never go into this public
repository.

```bash
flutter run --profile --dart-define=TELEMETRY_DEBUG=true
```
