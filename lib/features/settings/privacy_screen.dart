// lib/features/settings/privacy_screen.dart
import 'package:flutter/material.dart';

import '../../core/config/legal_config.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';

/// The one privacy policy screen. All text comes from l10n (en + vi); the
/// operator name and contact come from `legal_config.dart`.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sections = <(String, String)>[
      (l.privacySec1Title, l.privacySec1Body),
      (l.privacySec2Title, l.privacySec2Body),
      (l.privacySec3Title, l.privacySec3Body),
      (l.privacySec4Title, l.privacySec4Body),
      (l.privacySec5Title, l.privacySec5Body),
      (l.privacySec6Title, l.privacySec6Body),
      (l.privacySec7Title, l.privacySec7Body),
      (l.privacySec8Title, l.privacySec8Body),
      (l.privacySec9Title, l.privacySec9Body),
      (
        l.privacySec10Title,
        [
          if (kLegalEntityName != null) l.privacyController(kLegalEntityName!),
          l.privacySec10Body(kPrivacyContactEmail),
        ].join('\n'),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(l.privacyTitle,
            style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CommitmentCard(
              icon: Icons.phone_android_outlined,
              title: l.privacyCard1Title,
              body: l.privacyCard1Body),
          const SizedBox(height: 12),
          _CommitmentCard(
              icon: Icons.visibility_off_outlined,
              title: l.privacyCard2Title,
              body: l.privacyCard2Body),
          const SizedBox(height: 12),
          _CommitmentCard(
              icon: Icons.block_outlined,
              title: l.privacyCard3Title,
              body: l.privacyCard3Body),
          const SizedBox(height: 24),
          Text(l.privacyFullPolicy,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          for (final s in sections) _PolicySection(title: s.$1, body: s.$2),
          const SizedBox(height: 32),
          Text(l.privacyLastUpdated,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _CommitmentCard extends StatelessWidget {
  final IconData icon;
  final String title, body;
  const _CommitmentCard(
      {required this.icon, required this.title, required this.body});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 24, color: AppColors.primary),
          const SizedBox(width: 16),
          Expanded(
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(height: 4),
            Text(body,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 13, height: 1.5)),
          ])),
        ]),
      );
}

class _PolicySection extends StatelessWidget {
  final String title, body;
  const _PolicySection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 6),
          Text(body,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13, height: 1.6)),
        ]),
      );
}
