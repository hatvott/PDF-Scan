import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'vhs_apps.dart';

/// "Free apps from VHS": lists the other VHS apps, opens their store page.
class MoreAppsScreen extends StatelessWidget {
  const MoreAppsScreen({
    super.key,
    this.loader = loadVhsApps,
    this.linksLoader = loadVhsLinks,
  });

  final Future<List<VhsApp>> Function() loader;
  final Future<VhsLinks> Function() linksLoader;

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
              const SizedBox(height: 24),
              _CommunityBlock(linksLoader: linksLoader),
            ],
          );
        },
      ),
    );
  }
}

/// Share, rate and community buttons. The community button only shows when a
/// link is configured.
class _CommunityBlock extends StatelessWidget {
  const _CommunityBlock({required this.linksLoader});
  final Future<VhsLinks> Function() linksLoader;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return FutureBuilder<VhsLinks>(
      future: linksLoader(),
      builder: (context, snap) {
        final links = snap.data ?? const VhsLinks();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.communityTitle,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(l.communityBody, style: AppTextStyles.body),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const Key('communityShare'),
              icon: const Icon(Icons.share_outlined),
              label: Text(l.communityShare),
              onPressed: () => Share.share(
                  [l.communityShareText, if (links.share.isNotEmpty) links.share]
                      .join('\n')),
            ),
            OutlinedButton.icon(
              key: const Key('communityRate'),
              icon: const Icon(Icons.star_outline),
              label: Text(l.communityRate),
              onPressed: () async {
                final r = InAppReview.instance;
                if (await r.isAvailable()) await r.requestReview();
              },
            ),
            if (links.community.isNotEmpty)
              OutlinedButton.icon(
                key: const Key('communityJoin'),
                icon: const Icon(Icons.groups_outlined),
                label: Text(l.communityJoin),
                onPressed: () => launchUrl(Uri.parse(links.community),
                    mode: LaunchMode.externalApplication),
              ),
          ],
        );
      },
    );
  }
}
