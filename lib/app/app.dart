import 'package:cute_kid_fonts_flame/cute_kid_fonts_flame.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';

import '../features/army/army_screen.dart';
import '../features/battle/battle_demo_screen.dart';
import '../core/net/feed_client.dart';
import '../core/telemetry/telemetry.dart';
import '../features/games/hall_screen.dart';
import '../features/games/library_screens.dart';
import '../features/games/live_game_screen.dart';
import '../features/games/live_screen.dart';
import '../features/games/replay_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/map/map_screen.dart';
import '../features/map/module_screen.dart';
import '../features/settings/settings_screen.dart';
import '../l10n/app_localizations.dart';

final router = GoRouter(
  // Screens for anonymous statistics come from the route names (kScreenRoutes).
  observers: [TelemetryNavigatorObserver(kScreenRoutes)],
  // Dev/screenshot hook: flutter run --dart-define=ROUTE=/lesson/m02_l03
  initialLocation: const String.fromEnvironment('ROUTE', defaultValue: '/'),
  routes: [
    GoRoute(path: '/', name: 'map', builder: (_, _) => const MapScreen()),
    GoRoute(path: '/module/:n', name: 'module', builder: (_, s) => ModuleScreen(number: int.parse(s.pathParameters['n']!))),
    GoRoute(path: '/lesson/:id', name: 'lesson', builder: (_, s) => LessonScreen(lessonId: s.pathParameters['id']!)),
    GoRoute(path: '/army', name: 'army', builder: (_, _) => const ArmyScreen()),
    GoRoute(path: '/battle', name: 'battle', builder: (_, _) => const BattleDemoScreen()),
    GoRoute(path: '/hall', name: 'hall', builder: (_, _) => const HallScreen()),
    GoRoute(path: '/hall/golden', name: 'shelf_golden', builder: (_, _) => const GoldenBoardScreen()),
    GoRoute(path: '/hall/matches', name: 'shelf_matches', builder: (_, _) => const MatchesScreen()),
    GoRoute(path: '/hall/women', name: 'shelf_women', builder: (context, _) => PeopleScreen(shelfId: 'women', title: AppLocalizations.of(context).hallWomen)),
    GoRoute(path: '/hall/challenge', name: 'shelf_challenge', builder: (context, _) => PeopleScreen(shelfId: 'challenge', title: AppLocalizations.of(context).hallChallenge)),
    GoRoute(path: '/hall/group/:id', name: 'shelf_group', builder: (_, s) => GroupScreen(groupId: s.pathParameters['id']!)),
    GoRoute(path: '/game/:id', name: 'replay', builder: (_, s) => ReplayScreen(gameId: s.pathParameters['id']!)),
    GoRoute(path: '/live/:t', name: 'live', builder: (_, s) => LiveScreen(tournamentId: s.pathParameters['t']!)),
    GoRoute(
      path: '/live/:t/:r', name: 'live_round',
      builder: (_, s) => switch (s.extra) {
        final FeedRound round => LiveRoundScreen(tournamentId: s.pathParameters['t']!, round: round),
        _ => LiveRoundLoader(tournamentId: s.pathParameters['t']!, roundId: s.pathParameters['r']!),
      },
    ),
    GoRoute(
      path: '/live/:t/:r/:g', name: 'live_game',
      builder: (_, s) => LiveGameScreen(tournamentId: s.pathParameters['t']!, roundId: s.pathParameters['r']!, gameIndex: int.tryParse(s.pathParameters['g']!) ?? 0),
    ),
    GoRoute(path: '/settings', name: 'settings', builder: (_, _) => const SettingsScreen()),
  ],
);

class PrincessChessApp extends StatelessWidget {
  const PrincessChessApp({super.key, this.locale});

  /// Forced locale (tests, parent setting); null = device language.
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(colorSchemeSeed: const Color(0xFFEC6FAE), useMaterial3: true);
    return MaterialApp.router(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(textTheme: KidTextTheme.apply(base.textTheme)),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
