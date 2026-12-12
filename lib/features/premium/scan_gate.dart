import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_flags.dart';
import '../../core/iap/trial_quota.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

/// Call before opening any scanner. Returns how many pages the new session
/// may capture. With [paywallEnabled] off there is no page limit and no
/// paywall. With it on, when the trial is used up and there is no
/// subscription it opens the paywall and returns 0: the caller must not
/// start scanning. Viewing and sharing existing documents never goes
/// through this gate.
int requestScanBudget(BuildContext context, WidgetRef ref) {
  if (!ref.read(paywallEnabledProvider)) return kScanSessionMax;
  final budget = scanBudget(
    isPro: ref.read(isProProvider),
    remaining: ref.read(trialQuotaProvider.notifier).remaining,
  );
  if (budget == 0) context.push(Routes.premium);
  return budget;
}

/// Call when the user confirms a batch (export), not when pages are scanned.
/// No-op for subscribers and while [paywallEnabled] is off.
Future<void> recordScannedPages(WidgetRef ref, int pages) async {
  if (!ref.read(paywallEnabledProvider)) return;
  if (ref.read(isProProvider)) return;
  await ref.read(trialQuotaProvider.notifier).record(pages);
}
