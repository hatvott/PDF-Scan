import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/router/app_router.dart';
import 'vhs_apps.dart';

/// Small card on the export-success screen. Hidden when there are no other
/// VHS apps to show.
class MoreAppsCard extends StatelessWidget {
  const MoreAppsCard({super.key, this.loader = loadVhsApps});

  final Future<List<VhsApp>> Function() loader;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FutureBuilder<List<VhsApp>>(
      future: loader(),
      builder: (context, snap) {
        if (snap.data == null || snap.data!.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            child: ListTile(
              leading: const Icon(Icons.apps_rounded),
              title: Text(l.moreAppsTitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(Routes.moreApps),
            ),
          ),
        );
      },
    );
  }
}
