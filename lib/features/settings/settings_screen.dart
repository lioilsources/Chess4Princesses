import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';

import '../../app/providers.dart';
import '../../core/settings/settings.dart';
import '../../l10n/app_localizations.dart';
import '../board/piece_token.dart';
import '../games/library_screens.dart';
import '../../core/chess/types.dart';
import 'parent_gate.dart';

/// Parent settings: battles and classic pieces (Prompts/06-ZIVY_PRENOS_PLAN.md §10),
/// anonymous statistics (docs/telemetry.md), and "rate the app" behind the
/// parent gate (ol1n_liveops).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider).value ?? const Settings();
    final notifier = ref.read(settingsProvider.notifier);
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4D6),
      body: SafeArea(
        child: Column(
          children: [
            HallHeader(title: l10n.settingsTitle),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: SwitchListTile(
                      key: const ValueKey('settings.battles'),
                      value: s.battles,
                      onChanged: (v) {
                        if (!v) Telemetry.feature('battles_off');
                        notifier.change((x) => x.copyWith(battles: v));
                      },
                      secondary: const Icon(Icons.flash_on_rounded, size: 36, color: Color(0xFFFFA000)),
                      title: Text(l10n.settingsBattles),
                      subtitle: Text(l10n.settingsBattlesHint),
                    ),
                  ),
                  Card(
                    child: SwitchListTile(
                      key: const ValueKey('settings.classic'),
                      value: s.classicPieces,
                      onChanged: (v) {
                        if (v) Telemetry.feature('classic_pieces');
                        notifier.change((x) => x.copyWith(classicPieces: v));
                      },
                      secondary: const SizedBox.square(dimension: 40, child: ClassicPiece(piece: Piece(Side.white, PieceType.knight), size: 40)),
                      title: Text(l10n.settingsClassic),
                      subtitle: Text(l10n.settingsClassicHint),
                    ),
                  ),
                  // Shown only in a build that can send; off wipes the queue at once.
                  if (Telemetry.isConfigured) const Card(child: StatsTile()),
                  Card(
                    child: ListTile(
                      key: const ValueKey('settings.rate'),
                      leading: const Icon(Icons.star_rounded, size: 36, color: Color(0xFFFFC107)),
                      title: Text(l10n.settingsRate),
                      onTap: () async {
                        if (await showParentGate(context)) await Ol1nLiveOps.review.openStorePage();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Anonymous statistics on or off (docs/telemetry.md).
class StatsTile extends StatefulWidget {
  const StatsTile({super.key});

  @override
  State<StatsTile> createState() => _StatsTileState();
}

class _StatsTileState extends State<StatsTile> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SwitchListTile(
      key: const ValueKey('settings.stats'),
      value: Telemetry.isEnabled,
      onChanged: (v) async {
        await Telemetry.setEnabled(v);
        if (mounted) setState(() {});
      },
      secondary: const Icon(Icons.insights_rounded, size: 36, color: Color(0xFF7E57C2)),
      title: Text(l10n.settingsStats),
      subtitle: Text(l10n.settingsStatsHint),
    );
  }
}
