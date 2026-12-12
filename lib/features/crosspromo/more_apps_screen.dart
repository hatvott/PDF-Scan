import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'vhs_apps.dart';

/// "Free apps from VHS": lists the other VHS apps, opens their store page.
class MoreAppsScreen extends StatelessWidget {
  const MoreAppsScreen({super.key, this.loader = loadVhsApps});

  final Future<List<VhsApp>> Function() loader;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l.moreAppsTitle)),
      body: FutureBuilder<List<VhsApp>>(
        future: loader(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final apps = snap.data ?? const <VhsApp>[];
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(l.moreAppsIntro, style: AppTextStyles.body),
              const SizedBox(height: 16),
              if (apps.isEmpty)
                Text(l.moreAppsEmpty,
                    key: const Key('moreAppsEmpty'),
                    style: AppTextStyles.body.copyWith(color: AppColors.textSecondary)),
              for (final a in apps)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.apps_rounded),
                    title: Text(a.name),
                    subtitle: Text(a.desc(lang)),
                    trailing: a.storeUrl == null
                        ? null
                        : TextButton(
                            onPressed: () => launchUrl(Uri.parse(a.storeUrl!),
                                mode: LaunchMode.externalApplication),
                            child: Text(l.moreAppsOpen),
                          ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
