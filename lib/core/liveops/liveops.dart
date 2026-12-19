import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Release version, set by the release workflows (`--dart-define=APP_VERSION`).
const kAppVersion = String.fromEnvironment('APP_VERSION', defaultValue: '0.0.0');

/// `princesschess` in `apps.yaml` (StoreMetrics): kids app, App Store id below.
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

/// Review rules only (ol1n_liveops README, "Jen hodnocení"). Kids app: no automatic
/// prompt, nothing measured; the store page opens only behind the parent gate.
Future<void> initLiveOps() async {
  try {
    await Ol1nLiveOps.init(LiveOpsConfig(
      app: kLiveOpsApp,
      appVersion: kAppVersion,
      appStoreId: kAppStoreId,
      store: PrefsLiveOpsStore(),
      kids: true,
    ));
  } catch (_) {
    // The app works without it; the rate row then opens nothing.
  }
}
