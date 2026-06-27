import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/iap/iap_provider.dart';
import '../../core/providers/core_providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'restore_button.dart';

class RemoveAdsScreen extends ConsumerStatefulWidget {
  const RemoveAdsScreen({super.key});

  @override
  ConsumerState<RemoveAdsScreen> createState() => _RemoveAdsScreenState();
}

class _RemoveAdsScreenState extends ConsumerState<RemoveAdsScreen> {
  bool _loading = false;

  Future<void> _purchase() async {
    setState(() => _loading = true);
    try {
      final ok = await ref.read(purchaseServiceProvider).purchasePro();
      if (!mounted) return;
      if (ok) {
        ref.invalidate(isPurchasedProvider);
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Purchase failed. Try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Remove Ads')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Remove Ads Forever', style: AppTextStyles.screenTitle),
              const SizedBox(height: 32),
              const _FeatureRow(icon: Icons.block, label: 'Remove all ads'),
              const _FeatureRow(
                  icon: Icons.scanner_outlined,
                  label: 'Keep unlimited scans'),
              const _FeatureRow(
                  icon: Icons.verified_outlined,
                  label: 'No watermark, always'),
              const _FeatureRow(
                  icon: Icons.shopping_bag_outlined,
                  label: 'One-time purchase · No subscription'),
              const Spacer(),
              ElevatedButton(
                onPressed: _loading ? null : _purchase,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Remove Ads · \$2.99'),
              ),
              const SizedBox(height: 12),
              RestoreButton(
                  onRestored: () => ref.invalidate(isPurchasedProvider)),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.body),
        ],
      ),
    );
  }
}
