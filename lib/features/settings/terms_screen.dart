// lib/features/settings/terms_screen.dart
import 'package:flutter/material.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/theme/app_colors.dart';

/// Terms of Use (draft). Text comes from l10n (en + vi).
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final sections = <(String, String)>[
      (l.termsSec1Title, l.termsSec1Body),
      (l.termsSec2Title, l.termsSec2Body),
      (l.termsSec3Title, l.termsSec3Body),
      (l.termsSec4Title, l.termsSec4Body),
      (l.termsSec5Title, l.termsSec5Body),
      (l.termsSec6Title, l.termsSec6Body),
      (l.termsSec7Title, l.termsSec7Body),
    ];
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(l.termsTitle,
            style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final s in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.$1,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 6),
                    Text(s.$2,
                        style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            height: 1.6)),
                  ]),
            ),
          const SizedBox(height: 16),
          Text(l.termsLastUpdated,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
