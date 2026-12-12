import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/iap/trial_quota.dart';
import '../../core/providers/core_providers.dart';
import '../../core/router/app_router.dart';

/// Call before opening any scanner. Returns how many pages the new session
/// may capture. When the trial is used up and there is no subscription it
/// opens the paywall and returns 0: the caller must not start scanning.
/// Viewing and sharing existing documents never goes through this gate.
int requestScanBudget(BuildContext context, WidgetRef ref) {
  final budget = scanBudget(
    isPro: ref.read(isProProvider),
    remaining: ref.read(trialQuotaProvider.notifier).remaining,
  );
  if (budget == 0) context.push(Routes.premium);
  return budget;
}

/// Call after a scan session returns [pages] pages (no-op for subscribers).
Future<void> recordScannedPages(WidgetRef ref, int pages) async {
  if (ref.read(isProProvider)) return;
  await ref.read(trialQuotaProvider.notifier).record(pages);
}
