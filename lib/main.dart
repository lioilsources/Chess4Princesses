import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/content_lang.dart';
import 'core/liveops/liveops.dart';
import 'core/telemetry/telemetry.dart';

Future<void> main() async {
  final launchedAt = DateTime.now();
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await loadContentCatalogs();
  // Anonymous statistics (docs/telemetry.md): the app never waits on them.
  initTelemetry(launchedAt: launchedAt).ignore();
  await initLiveOps();
  runApp(const ProviderScope(child: PrincessChessApp()));
}
