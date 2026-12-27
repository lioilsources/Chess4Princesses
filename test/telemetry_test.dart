// The checks every measured ol1n app runs (Ol1nTelemetry README, "Testovací
// sada"): dictionary ↔ docs/telemetry.md, no free text, literal event names,
// no key → no network, off → nothing. The version check against pubspec.yaml
// is left out: kAppVersion comes from --dart-define=APP_VERSION (the tag).

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';
import 'package:ol1n_telemetry/testing.dart';
import 'package:princesschess/core/lessons/lesson.dart';
import 'package:princesschess/core/liveops/liveops.dart';
import 'package:princesschess/core/telemetry/telemetry.dart';

Lesson _lesson() => Lesson.fromYaml('''
id: m02_l03
module: 2
title: x
story: x
rules: piece_only
tasks:
  - {goal: reach_square, fen: "8/8/8/8/8/8/R7/8", stars: [a3], max_moves: 1}
  - {goal: reach_square, fen: "8/8/8/8/8/8/R7/8", stars: [a4], max_moves: 1}
''');

Future<void> _init(FakeSink sink) => Telemetry.init(
  app: kTelemetryApp,
  appVersion: kAppVersion,
  dictionary: princessChessDictionary,
  store: MemoryTelemetryStore(),
  lang: () => 'en',
  sink: sink,
  startTimer: false,
  observeLifecycle: false,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('docs/telemetry.md lists exactly the dictionary', () {
    expect(telemetryDocProblems(princessChessDictionary, File('docs/telemetry.md').readAsStringSync()), isEmpty);
  });

  test('no property is free text', () {
    expect(telemetryDictionaryProblems(princessChessDictionary), isEmpty);
  });

  test('the code sends only dictionary events, and every one of them', () {
    expect(telemetryTrackCallProblems(princessChessDictionary), isEmpty);
  });

  test('no key, no network', () async {
    expect(await telemetryNoKeyProblems(princessChessDictionary), isEmpty);
  }, skip: const bool.fromEnvironment('TELEMETRY_DEBUG'));

  test('off means nothing', () async {
    expect(await telemetryOffProblems(princessChessDictionary), isEmpty);
  });

  test('every named route maps to a screen of the dictionary', () {
    final src = File('lib/app/app.dart').readAsStringSync();
    final names = [for (final m in RegExp(r"name: '([a-z_]+)'").allMatches(src)) m.group(1)!];
    expect(names, isNotEmpty);
    for (final n in names) {
      expect(kScreenRoutes.keys, contains(n), reason: 'route $n');
    }
    expect(princessChessDictionary.screens, containsAll(kScreenRoutes.values.toSet()));
  });

  test('lesson number from the id', () {
    expect(lessonNumber('m02_l03'), 3);
    expect(lessonNumber('t'), 0);
  });

  group('flows', () {
    late FakeSink sink;
    setUp(() async {
      Telemetry.resetForTest();
      sink = FakeSink();
      await _init(sink);
    });
    tearDown(Telemetry.resetForTest);

    List<TelemetryEvent> appEvents() => [
      for (final e in Telemetry.debugQueue)
        if (e.name != 'app_open') e,
    ];

    test('a finished lesson is ok with its stars, and the activation', () {
      final t = LessonTelemetry(_lesson(), again: false)..started();
      t.progress(1);
      t.finished(3);
      t.left(); // the screen closes afterwards: nothing more
      final events = appEvents();
      expect([for (final e in events) e.name], ['lesson_start', 'lesson_end', 'activation']);
      expect(events[0].props, containsPair('module', 2));
      expect(events[0].props, containsPair('lesson', 3));
      expect(events[0].props, containsPair('again', false));
      expect(events[1].props, containsPair('result', 'ok'));
      expect(events[1].props, containsPair('stars', 3));
      expect(events[1].props, containsPair('tasks_done', 2));
    });

    test('a lesson left midway is cancel with the tasks won', () {
      final t = LessonTelemetry(_lesson(), again: true)..started();
      t.progress(1);
      t.left();
      final end = appEvents().last;
      expect(end.name, 'lesson_end');
      expect(end.props, containsPair('result', 'cancel'));
      expect(end.props, containsPair('tasks_done', 1));
      expect(end.props, containsPair('stars', 0));
    });

    test('a game watched to the end is ok once', () {
      final w = WatchTelemetry('library')..started();
      w.watched();
      w.left();
      final events = appEvents();
      expect([for (final e in events) e.name], ['watch_start', 'watch_end']);
      expect(events.last.props, containsPair('result', 'ok'));
      expect(events.last.props, containsPair('kind', 'library'));
    });
  });
}
