import 'package:flutter/widgets.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';
import '../lessons/lesson.dart';
import '../liveops/liveops.dart';

/// Id of the app in StoreMetrics `apps.yaml` (shared with ol1n_liveops).
const kTelemetryApp = kLiveOpsApp;

/// Tester build: `--dart-define=TESTER=true`.
const kTesterBuild = bool.fromEnvironment('TESTER');

/// GoRoute names → screens. Every route in `lib/app/app.dart` has a `name:`
/// from this map; an unnamed route is `other`. Path values (lesson and game
/// ids) never leave the device.
const kScreenRoutes = {
  'map': 'map',
  'module': 'module',
  'lesson': 'lesson',
  'army': 'army',
  'battle': 'battle',
  'hall': 'hall',
  'shelf_golden': 'shelf',
  'shelf_matches': 'shelf',
  'shelf_women': 'shelf',
  'shelf_challenge': 'shelf',
  'shelf_group': 'shelf',
  'replay': 'replay',
  'live': 'live',
  'live_round': 'live_round',
  'live_game': 'live_game',
  'settings': 'settings',
};

/// The one event dictionary of PrincessChess, mirrored in `docs/telemetry.md`.
final princessChessDictionary = TelemetryDictionary(
  appVersion: kAppVersion,
  languages: {for (final l in AppLocalizations.supportedLocales) telemetryLocaleId(l)},
  screens: kScreenRoutes.values.toSet(),
  features: {'battles_off', 'classic_pieces', 'army_pick', 'live_on', 'chronicle'},
  events: {
    ...TelemetryDictionary.liveOps(coreActions: {kLessonCompleted}),
    ...TelemetryDictionary.flow(
      'lesson',
      start: {'module': const IntProp(99), 'lesson': const IntProp(99), 'again': const BoolProp()},
      end: {'module': const IntProp(99), 'lesson': const IntProp(99), 'stars': const IntProp(3), 'tasks_done': const IntProp(99)},
    ),
    ...TelemetryDictionary.flow(
      'watch',
      start: {
        'kind': const EnumProp({'library', 'live'}),
      },
      end: {
        'kind': const EnumProp({'library', 'live'}),
      },
    ),
  },
);

/// [TelemetryStore] over the SharedPreferences the app already keeps
/// (`telemetry_*` keys).
class PrefsTelemetryStore implements TelemetryStore {
  PrefsTelemetryStore(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<String?> read(String key) async => _prefs.getString(key);

  @override
  Future<void> write(String key, String value) => _prefs.setString(key, value);

  @override
  Future<void> remove(String key) => _prefs.remove(key);
}

/// `lang` of every event: the language MaterialApp resolves right now
/// (Flutter's default resolution, the app sets no callback).
String telemetryLang() => telemetryLocaleId(basicLocaleListResolution(WidgetsBinding.instance.platformDispatcher.locales, AppLocalizations.supportedLocales));

/// Anonymous statistics (docs/telemetry.md). Not awaited by the app; a build
/// without TELEMETRY_KEY and TELEMETRY_HOST records and sends nothing.
Future<void> initTelemetry({DateTime? launchedAt}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await Telemetry.init(
      app: kTelemetryApp,
      appVersion: kAppVersion,
      dictionary: princessChessDictionary,
      store: PrefsTelemetryStore(prefs),
      lang: telemetryLang,
      tester: kTesterBuild,
      // Progress, settings or armies saved before this build: played before
      // measuring began.
      hadDataBefore: () => prefs.getKeys().any((k) => !k.startsWith('telemetry_') && !k.startsWith('liveops_')),
      launchedAt: launchedAt,
    );
  } catch (_) {
    // The app works without it.
  }
}

/// Lesson number inside its module, from ids like `m02_l03`; 0 if unknown.
int lessonNumber(String id) => int.tryParse(RegExp(r'_l(\d+)$').firstMatch(id)?.group(1) ?? '') ?? 0;

/// One lesson on screen as the `lesson` flow. Measuring never steers the
/// lesson: nothing here is read back.
class LessonTelemetry {
  LessonTelemetry(this.lesson, {required this.again});

  final Lesson lesson;

  /// The lesson already had stars before this attempt.
  final bool again;

  TelemetryFlow? _flow;
  int _tasksDone = 0;

  Map<String, Object> get _ids => {'module': lesson.module.clamp(0, 99), 'lesson': lessonNumber(lesson.id).clamp(0, 99)};

  void started() {
    _tasksDone = 0;
    _flow = Telemetry.flow(
      'lesson',
      {..._ids, 'again': again},
      // Left in the background and never back: ends with these.
      () => {..._ids, 'stars': 0, 'tasks_done': _tasksDone.clamp(0, 99)},
    );
  }

  /// Tasks of this lesson won so far.
  void progress(int tasksDone) => _tasksDone = tasksDone;

  /// All tasks done. The first lesson finished on this install is the
  /// activation.
  void finished(int stars) {
    _end('ok', stars: stars, tasksDone: lesson.tasks.length);
    Telemetry.activation();
  }

  /// The lesson screen closed before the end; nothing when already ended.
  void left() => _end('cancel');

  void _end(String result, {int stars = 0, int? tasksDone}) {
    final f = _flow;
    _flow = null;
    if (f == null || f.ended) return;
    f.end(result, {..._ids, 'stars': stars.clamp(0, 3), 'tasks_done': (tasksDone ?? _tasksDone).clamp(0, 99)});
  }
}

/// Watching one game (a library replay or a live game) as the `watch` flow:
/// `ok` once it is played to the end (the sticker), `cancel` if left before.
class WatchTelemetry {
  WatchTelemetry(this.kind);

  /// `library` or `live`.
  final String kind;
  TelemetryFlow? _flow;

  void started() => _flow ??= Telemetry.flow('watch', {'kind': kind}, () => {'kind': kind});

  void watched() => _end('ok');

  void left() => _end('cancel');

  void _end(String result) {
    final f = _flow;
    if (f == null || f.ended) return;
    f.end(result, {'kind': kind});
  }
}
