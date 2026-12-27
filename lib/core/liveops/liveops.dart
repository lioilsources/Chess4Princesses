import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Release version, set by the release workflows (`--dart-define=APP_VERSION`).
const kAppVersion = String.fromEnvironment('APP_VERSION', defaultValue: '0.0.0');

/// `princesschess` in `apps.yaml` (StoreMetrics), App Store id below. Not a kids
/// app since 27. 12. 2026 (Olin: "nechci dětské appky"), so it is measured.
const kLiveOpsApp = 'princesschess';
const kAppStoreId = '6835740612';

/// Core action for the review rules: a finished lesson.
const kLessonCompleted = 'lesson_completed';

class PrefsLiveOpsStore implements LiveOpsStore {
  @override
  Future<String?> read(String k) async => (await SharedPreferences.getInstance()).getString(k);
  @override
  Future<void> write(String k, String v) async => (await SharedPreferences.getInstance()).setString(k, v);
  @override
  Future<void> remove(String k) async => (await SharedPreferences.getInstance()).remove(k);
}

/// Review rules only (ol1n_liveops README, "Jen hodnocení"): the app reports the
/// core action, no automatic prompt; the store page opens behind the parent gate.
/// `core_action` and `store_review_link` go to anonymous statistics.
Future<void> initLiveOps() async {
  try {
    await Ol1nLiveOps.init(LiveOpsConfig(
      app: kLiveOpsApp,
      appVersion: kAppVersion,
      appStoreId: kAppStoreId,
      store: PrefsLiveOpsStore(),
      kids: false,
      meter: Telemetry.track,
    ));
  } catch (_) {
    // The app works without it; the rate row then opens nothing.
  }
}
