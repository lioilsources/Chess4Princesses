import 'dart:math';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Parent gate for store links in a kids app: a multiplication a five-year-old
/// cannot solve, answered by one of four buttons. Resolves true only on the
/// right answer.
Future<bool> showParentGate(BuildContext context, {Random? random}) async {
  final r = random ?? Random();
  final a = 6 + r.nextInt(4), b = 6 + r.nextInt(4);
  final answer = a * b;
  final options = <int>{answer};
  while (options.length < 4) {
    final o = answer + (r.nextInt(5) - 2) * (1 + r.nextInt(3));
    if (o > 0) options.add(o);
  }
  final shuffled = options.toList()..shuffle(r);
  final picked = await showDialog<int>(
    context: context,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx);
      return AlertDialog(
        key: const ValueKey('parentGate'),
        title: Text(l10n.parentGateTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.parentGateAsk(a, b), style: Theme.of(ctx).textTheme.titleLarge),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                for (final o in shuffled)
                  FilledButton(
                    key: ValueKey('parentGate.$o'),
                    onPressed: () => Navigator.of(ctx).pop(o),
                    child: Text('$o'),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
          ),
        ],
      );
    },
  );
  return picked == answer;
}
