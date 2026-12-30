import 'package:flutter/material.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../support/donate_sheet.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/config/app_flags.dart';
import '../../core/config/legal_config.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/settings/launch_prefs.dart';
import '../../core/storage/models/app_settings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/tips/first_use_tip.dart';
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
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600));
            }),
            onTap: () => context.push(Routes.languageSelect),
          ),

          // 2. Output quality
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
                    outputQuality: v,
                  );
                  await box.put('settings', updated);
                  ref.invalidate(settingsProvider);
                },
              ),
            );
          }),

          const Divider(height: 1),
          _SectionHeader(l10n.settingsLaunchSection),
          const _LaunchSwitches(),
          ListTile(
            leading: const Icon(Icons.lightbulb_outline),
            title: Text(l10n.tipReplay),
            onTap: () async {
              await FirstUseTips.reset(ref.read(sharedPrefsProvider));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.tipReplayDone)));
              }
            },
          ),

          if (ref.watch(paywallEnabledProvider)) ...[
            const Divider(height: 1),
            _SectionHeader(l10n.settingsPremiumSection),
            _SettingsTile(
              icon: Icons.workspace_premium_outlined,
              title: l10n.settingsSubscription,
              subtitle: l10n.settingsSubscriptionDesc,
              onTap: () => context.push(Routes.premium),
            ),
          ],
          const Divider(height: 1),
          _SectionHeader(l10n.settingsAbout),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(l10n.settingsAboutText, style: AppTextStyles.body),
          ),
          const Divider(height: 1),
          _SettingsTile(
            icon: Icons.favorite_border,
            title: l10n.settingsDonate,
            onTap: () => showDonateSheet(context),
          ),
          _SettingsTile(
            icon: Icons.apps_rounded,
            title: l10n.settingsMoreApps,
            onTap: () => context.push(Routes.moreApps),
          ),
          const Divider(height: 1),
          _SectionHeader(l10n.settingsLegal),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: l10n.settingsPrivacyPolicy,
            onTap: () => context.push(Routes.privacy),
          ),
          _SettingsTile(
            icon: Icons.description_outlined,
            title: l10n.settingsTerms,
            onTap: () => context.push(Routes.terms),
          ),
          const Divider(height: 1),
          _SectionHeader(l10n.settingsSupport),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: l10n.settingsContactSupport,
            subtitle: kPrivacyContactEmail,
            onTap: () {
              Clipboard.setData(
                const ClipboardData(text: kPrivacyContactEmail),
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
          Center(child: Image.asset('assets/images/logo.png', width: 64, height: 64)),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'Scanee\n${l10n.settingsVersion('1.0.0')}',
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

class _LaunchSwitches extends ConsumerStatefulWidget {
  const _LaunchSwitches();
  @override
  ConsumerState<_LaunchSwitches> createState() => _LaunchSwitchesState();
}

class _LaunchSwitchesState extends ConsumerState<_LaunchSwitches> {
  bool _crashOn = false;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((sp) {
      if (mounted) {
        setState(() => _crashOn = sp.getBool('crash_reports_enabled') ?? false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = ref.read(launchPrefsProvider);
    return Column(children: [
      SwitchListTile(
        secondary: const Icon(Icons.camera_alt_outlined),
        title: Text(l10n.launchPrefsCameraTitle),
        subtitle: Text(l10n.launchPrefsCameraDesc),
        value: p.autoCamera,
        onChanged: (v) async {
          await p.setAutoCamera(v);
          setState(() {});
        },
      ),
      SwitchListTile(
        secondary: const Icon(Icons.burst_mode_outlined),
        title: Text(l10n.launchPrefsBatchTitle),
        subtitle: Text(l10n.launchPrefsBatchDesc),
        value: p.autoBatch,
        onChanged: (v) async {
          await p.setAutoBatch(v);
          setState(() {});
        },
      ),
      SwitchListTile(
        secondary: const Icon(Icons.bug_report_outlined),
        title: Text(l10n.crashReportsTitle),
        subtitle: Text(l10n.crashReportsDesc),
        value: _crashOn,
        onChanged: (v) async {
          final sp = await SharedPreferences.getInstance();
          await sp.setBool('crash_reports_enabled', v);
          try {
            await FirebaseCrashlytics.instance
                .setCrashlyticsCollectionEnabled(v);
          } catch (_) {}
          setState(() => _crashOn = v);
        },
      ),
    ]);
  }
}
