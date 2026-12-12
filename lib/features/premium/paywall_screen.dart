import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../core/l10n/generated/app_localizations.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Yearly package with the price read from the store; null when unavailable.
final yearlyPackageProvider = FutureProvider.autoDispose<Package?>(
  (ref) => ref.read(purchaseServiceProvider).loadYearlyPackage(),
);

/// Subscription screen: price, period, auto-renewal, restore. No countdowns,
/// no pre-selected extras, a plain way back.
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _busy = false;

  void _toast(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  Future<void> _subscribe(Package package) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final ok = await ref.read(purchaseServiceProvider).purchase(package);
      if (mounted && ok) context.pop();
    } catch (_) {
      if (mounted) _toast(l10n.paywallPurchaseFailed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restore() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final ok = await ref.read(purchaseServiceProvider).restore();
      if (!mounted) return;
      _toast(ok ? l10n.paywallRestored : l10n.paywallRestoreNone);
      if (ok) context.pop();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isPro = ref.watch(isProProvider);
    final package = ref.watch(yearlyPackageProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsSubscription)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          children: [
            Text(l10n.paywallTitle, style: AppTextStyles.screenTitle),
            const SizedBox(height: 8),
            Text(isPro ? l10n.paywallActive : l10n.paywallIntro,
                style: AppTextStyles.body),
            const SizedBox(height: 24),
            _FeatureRow(
                icon: Icons.burst_mode_rounded,
                label: l10n.paywallFeatureUnlimited),
            _FeatureRow(
                icon: Icons.manage_search,
                label: l10n.paywallFeatureSearchable),
            _FeatureRow(
                icon: Icons.drive_file_rename_outline,
                label: l10n.paywallFeatureAutoName),
            _FeatureRow(
                icon: Icons.auto_fix_high, label: l10n.paywallFeatureAiClean),
            _FeatureRow(
                icon: Icons.verified_outlined,
                label: l10n.paywallFeatureNoWatermark),
            _FeatureRow(
                icon: Icons.phone_iphone, label: l10n.paywallFeatureOnDevice),
            const SizedBox(height: 24),
            if (!isPro) ..._purchaseSection(l10n, package),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: _busy ? null : _restore,
                child: Text(l10n.paywallRestore),
              ),
            ),
            if (isPro)
              Center(
                child: TextButton(
                  onPressed: () => ref
                      .read(purchaseServiceProvider)
                      .openManagement(),
                  child: Text(l10n.paywallManage),
                ),
              ),
            Center(
              child: TextButton(
                onPressed: () => context.push(Routes.privacy),
                child: Text(l10n.paywallPrivacy),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: () => context.push(Routes.terms),
                child: Text(l10n.paywallTermsLink),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _purchaseSection(
      AppLocalizations l10n, AsyncValue<Package?> package) {
    final pkg = package.valueOrNull;
    if (package.isLoading) {
      return const [Center(child: CircularProgressIndicator())];
    }
    if (pkg == null) {
      return [
        Text(l10n.paywallPriceUnavailable, style: AppTextStyles.body),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => ref.invalidate(yearlyPackageProvider),
          child: Text(l10n.paywallRetry),
        ),
      ];
    }
    final price = pkg.storeProduct.priceString;
    return [
      Text(l10n.paywallPriceYear(price), style: AppTextStyles.screenTitle),
      const SizedBox(height: 12),
      ElevatedButton(
        onPressed: _busy ? null : () => _subscribe(pkg),
        child: _busy
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.onPrimary),
              )
            : Text(l10n.paywallSubscribe(price)),
      ),
      const SizedBox(height: 12),
      Text(l10n.paywallTrialNote,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      const SizedBox(height: 8),
      Text(l10n.paywallTerms,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
    ];
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: AppTextStyles.body)),
        ]),
      );
}
