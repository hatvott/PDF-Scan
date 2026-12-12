import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_flags.dart';
import '../providers/core_providers.dart';

/// Features of the advanced plan. All of them run on the device.
/// Everything else (scan, batch, split, compress, share, no watermark) is
/// free and never goes through [PremiumAccess].
enum PremiumFeature {
  /// Auto clean-up of the page photo (white background, contrast).
  aiClean,

  /// Hidden text layer from on-device OCR, so the PDF can be searched.
  searchablePdf,

  /// File name taken from the first lines of the scanned text.
  autoName,
}

/// Decides whether a [PremiumFeature] can be used right now.
///
/// While [paywallEnabled] is off (phase 1) every feature is open. Once it is
/// on, a feature needs the active subscription.
class PremiumAccess {
  const PremiumAccess({required this.paywallOn, required this.isPro});

  final bool paywallOn;
  final bool isPro;

  bool canUse(PremiumFeature feature) => !paywallOn || isPro;

  /// True when the UI should show a lock next to [feature].
  bool isLocked(PremiumFeature feature) => !canUse(feature);
}

final premiumAccessProvider = Provider<PremiumAccess>((ref) => PremiumAccess(
      paywallOn: ref.watch(paywallEnabledProvider),
      isPro: ref.watch(isProProvider),
    ));
