import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/premium/premium_feature.dart';
import '../../core/router/app_router.dart';

/// Returns true when [feature] can be used. When it is locked it opens the
/// subscription screen and returns false: the caller must not run the feature.
bool ensurePremium(BuildContext context, WidgetRef ref, PremiumFeature feature) {
  if (ref.read(premiumAccessProvider).canUse(feature)) return true;
  context.push(Routes.premium);
  return false;
}
