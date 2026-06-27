import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/models/app_settings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _SectionHeader('Preferences'),

          // 1. Language row
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Ngôn ngữ / Language'),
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
              title: const Text('Tự động duyệt ảnh'),
              subtitle: const Text('Thời gian chờ trước khi tự duyệt'),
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
              title: const Text('Chất lượng PDF'),
              trailing: DropdownButton<String>(
                value: settings.outputQuality,
                underline: const SizedBox.shrink(),
                items: const [
                  DropdownMenuItem(value: 'compact', child: Text('Nhỏ gọn')),
                  DropdownMenuItem(value: 'balanced', child: Text('Cân bằng')),
                  DropdownMenuItem(value: 'best', child: Text('Cao nhất')),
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
          const _SectionHeader('Premium'),
          _SettingsTile(
            icon: Icons.block,
            title: 'Remove Ads',
            subtitle: 'One-time purchase · No subscription',
            onTap: () => context.push(Routes.premium),
          ),
          const Divider(height: 1),
          const _SectionHeader('Legal'),
          _SettingsTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: () => context.push(Routes.privacy),
          ),
          const Divider(height: 1),
          const _SectionHeader('Support'),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: 'Contact Support',
            subtitle: 'evotek.ai@gmail.com',
            onTap: () {
              Clipboard.setData(
                const ClipboardData(text: 'evotek.ai@gmail.com'),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Email copied to clipboard'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          const Center(
            child: Text(
              'Free PDF Scanner\nVersion 1.0.0',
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
