import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/content_lang.dart';
import 'core/liveops/liveops.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await loadContentCatalogs();
  await initLiveOps();
  runApp(const ProviderScope(child: PrincessChessApp()));
}
