import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:princesschess/features/settings/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'live_screen_test.dart' show LiveFeedFake, liveTestApp;

class _FakeReview implements ReviewPlatform {
  int prompts = 0;
  int storePages = 0;
  String? appStoreId;

  @override
  Future<bool> isAvailable() async => true;
  @override
  Future<void> requestReview() async => prompts++;
  @override
  Future<void> openStoreListing({String? appStoreId}) async {
    storePages++;
    this.appStoreId = appStoreId;
  }
}

/// Reads "Kolik je a × b?" from the gate and returns the button key for [right] or a wrong one.
Finder _answer(WidgetTester t, {required bool right}) {
  final q = t.widget<Text>(find.textContaining('Kolik je')).data!;
  final m = RegExp(r'(\d+) × (\d+)').firstMatch(q)!;
  final answer = int.parse(m[1]!) * int.parse(m[2]!);
  if (right) return find.byKey(ValueKey('parentGate.$answer'));
  return find.byWidgetPredicate((w) => w is FilledButton && w.key != ValueKey('parentGate.$answer')).first;
}

void main() {
  late _FakeReview review;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    review = _FakeReview();
    await Ol1nLiveOps.init(
      LiveOpsConfig(app: 'princesschess', appVersion: '1.0.0', appStoreId: '6835740612', store: MemoryLiveOpsStore(), kids: true),
      platform: review,
      observeLifecycle: false,
    );
  });
  tearDown(Ol1nLiveOps.resetForTest);

  Future<void> openGate(WidgetTester t) async {
    await t.pumpWidget(liveTestApp(const SettingsScreen(), LiveFeedFake()));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('settings.rate')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('parentGate')), findsOneWidget);
    expect(find.text('Pro rodiče'), findsOneWidget);
  }

  testWidgets('rate row: the right answer opens the store page, never the review prompt', (t) async {
    await openGate(t);
    await t.tap(_answer(t, right: true));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('parentGate')), findsNothing);
    expect(review.storePages, 1);
    expect(review.appStoreId, '6835740612');
    expect(review.prompts, 0);
  });

  testWidgets('rate row: a wrong answer or cancel opens nothing', (t) async {
    await openGate(t);
    await t.tap(_answer(t, right: false));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('parentGate')), findsNothing);
    await t.tap(find.byKey(const ValueKey('settings.rate')));
    await t.pumpAndSettle();
    await t.tap(find.text('Zrušit'));
    await t.pumpAndSettle();
    expect(review.storePages, 0);
  });

  testWidgets('kids app: a happy moment outside the parent zone never prompts', (t) async {
    for (var i = 0; i < 10; i++) {
      Ol1nLiveOps.coreAction('lesson_completed');
    }
    Ol1nLiveOps.review.happyMoment('lesson_completed');
    await t.pump(const Duration(seconds: 3));
    expect(review.prompts, 0);
  });
}
