import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/settings/launch_prefs.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Khay hỏi 1 lần: có muốn tự mở camera / quét lô khi mở app không.
/// Không chặn quét: đóng khay bằng vuốt xuống cũng được (coi như "để sau").
Future<void> showLaunchPrefsSheet(BuildContext context, WidgetRef ref) async {
  final prefs = ref.read(launchPrefsProvider);
  await prefs.markAsked();
  if (!context.mounted) return;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _LaunchPrefsSheet(),
  );
}

class _LaunchPrefsSheet extends ConsumerStatefulWidget {
  const _LaunchPrefsSheet();
  @override
  ConsumerState<_LaunchPrefsSheet> createState() => _LaunchPrefsSheetState();
}

class _LaunchPrefsSheetState extends ConsumerState<_LaunchPrefsSheet> {
  late bool _camera;
  late bool _batch;

  @override
  void initState() {
    super.initState();
    final p = ref.read(launchPrefsProvider);
    _camera = p.autoCamera;
    _batch = p.autoBatch;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.read(launchPrefsProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(l10n.launchPrefsTitle, style: AppTextStyles.screenTitle),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.launchPrefsCameraTitle),
            subtitle: Text(l10n.launchPrefsCameraDesc),
            value: _camera,
            onChanged: (v) {
              setState(() => _camera = v);
              prefs.setAutoCamera(v);
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.launchPrefsBatchTitle),
            subtitle: Text(l10n.launchPrefsBatchDesc),
            value: _batch,
            onChanged: (v) {
              setState(() => _batch = v);
              prefs.setAutoBatch(v);
            },
          ),
          const SizedBox(height: 4),
          Text(l10n.launchPrefsHint,
              style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.launchPrefsDone),
          ),
        ]),
      ),
    );
  }
}
