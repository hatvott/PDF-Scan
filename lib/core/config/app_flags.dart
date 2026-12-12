import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Master switch for the subscription model. Change it here only.
///
/// false (current, "free with sponsors"): no page limit, no scan blocking,
/// no purchase or quota screen, RevenueCat is not started. The subscription
/// code (PurchaseService, TrialQuota, PaywallScreen) stays in the app.
/// true: the 50-page trial, the paywall and the subscription come back.
/// Before turning it on, review the privacy policy and store disclosures.
const bool paywallEnabled = false;

/// [paywallEnabled] as a provider so tests can switch it.
final paywallEnabledProvider = Provider<bool>((_) => paywallEnabled);
