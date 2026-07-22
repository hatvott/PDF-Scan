import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/models/app_settings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          _SectionHeader(l10n.settingsPreferences),

          // 1. Language row
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.settingsLanguage),
            trailing: Consumer(builder: (_, ref, __) {
              final locale = ref.watch(localeProvider);
              return Text(locale.languageCode.toUpperCase(),
                style: const TextStyle(color: Color(0xFF14B8A6), fontWeight: FontWeight.w600));
            }),
            onTap: () => context.push(Routes.languageSelect),
          ),

          // 2. Auto-approve delay (for batch scan)
          Consumer(builder: (_, ref, __) {
            final settings = ref.watch(settingsProvider);
            return ListTile(
              leading: const Icon(Icons.timer_outlined),
              title: Text(l10n.settingsAutoApprove),
              subtitle: Text(l10n.settingsAutoApproveDesc),
              trailing: SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 3, label: Text('3s')),
                  ButtonSegment(value: 4, label: Text('4s')),
                  ButtonSegment(value: 5, label: Text('5s')),
                ],
                selected: {settings.autoApproveDelaySeconds},
                onSelectionChanged: (s) async {
                  final box = ref.read(settingsBoxProvider);
                  final updated = AppSettings(
                    autoApproveDelaySeconds: s.first,
                    showEarnStripInCamera: settings.showEarnStripInCamera,
                    outputQuality: settings.outputQuality,
                  );
                  await box.put('settings', updated);
                  ref.invalidate(settingsProvider);
                },
              ),
            );
          }),

          // 3. Output quality
          Consumer(builder: (_, ref, __) {
            final settings = ref.watch(settingsProvider);
            return ListTile(
              leading: const Icon(Icons.high_quality_outlined),
              title: Text(l10n.settingsQuality),
              trailing: DropdownButton<String>(
                value: settings.outputQuality,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(value: 'compact', child: Text(l10n.settingsQualityCompact)),
                  DropdownMenuItem(value: 'balanced', child: Text(l10n.settingsQualityBalanced)),
                  DropdownMenuItem(value: 'best', child: Text(l10n.settingsQualityBest)),
                ],
                onChanged: (v) async {
                  if (v == null) return;
                  final box = ref.read(settingsBoxProvider);
                  final updated = AppSettings(
                    autoApproveDelaySeconds: settings.autoApproveDelaySeconds,
                    showEarnStripInCamera: settings.showEarnStripInCamera,
                    outputQuality: v,
                  );
                  await box.put('settings', updated);
                  ref.invalidate(settingsProvider);
                },
              ),
            );
          }),

          const Divider(height: 1),
          _SectionHeader(l10n.settingsPremiumSection),
          _SettingsTile(
            icon: Icons.block,
            title: l10n.settingsRemoveAds,
            subtitle: l10n.settingsRemoveAdsDesc,
            onTap: () => context.push(Routes.premium),
          ),
          const Divider(height: 1),
          _SectionHeader(l10n.settingsLegal),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: l10n.settingsPrivacyPolicy,
            onTap: () => context.push(Routes.privacy),
          ),
          const Divider(height: 1),
          _SectionHeader(l10n.settingsSupport),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: l10n.settingsContactSupport,
            subtitle: 'evotek.ai@gmail.com',
            onTap: () {
              Clipboard.setData(
                const ClipboardData(text: 'evotek.ai@gmail.com'),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.settingsEmailCopied),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              'Free PDF Scanner\n${l10n.settingsVersion('1.0.0')}',
              textAlign: TextAlign.center,
              style: AppTextStyles.caption,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.caption.copyWith(
          letterSpacing: 0.8,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: AppTextStyles.body),
      subtitle: subtitle != null
          ? Text(subtitle!, style: AppTextStyles.caption)
          : null,
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
