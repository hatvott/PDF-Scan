import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/sponsor_config.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';

const double sponsorLabelFontSize = 12;
const Color sponsorLabelColor = AppColors.textSecondary;

/// Static sponsor card. Renders nothing when [sponsor] is null. Never blocks
/// anything: it is a plain row, tappable only when a link is configured.
class SponsorCard extends StatelessWidget {
  const SponsorCard({super.key, this.sponsor = kSponsor});

  final SponsorConfig? sponsor;

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.scheme != 'https') return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      // No browser available: ignore, the card is informational.
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = sponsor;
    if (s == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final tagline = s.taglineFor(Localizations.localeOf(context).languageCode);
    final url = s.url;

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Legal: the card is an ad, so the label must be clearly readable
          // (>= 12 px, contrast >= 4.5:1 on the card surface).
          Text(l10n.sponsorLabel,
              key: const ValueKey('sponsor_label'),
              style: const TextStyle(
                  fontSize: sponsorLabelFontSize,
                  fontWeight: FontWeight.w700,
                  color: sponsorLabelColor)),
          const SizedBox(height: 4),
          Text(s.name,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          if (tagline.isNotEmpty)
            Text(tagline,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );

    return Container(
      key: const ValueKey('sponsor_card'),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: url == null
          ? content
          : InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _open(url),
              child: content,
            ),
    );
  }
}
