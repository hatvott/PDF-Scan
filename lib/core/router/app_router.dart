import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/documents/documents_screen.dart';
import '../../features/scan/scan_screen.dart';
import '../../features/crop/crop_screen.dart';
import '../../features/enhance/enhance_screen.dart';
import '../../features/review/review_screen.dart';
import '../../features/export/export_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/premium/remove_ads_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/language_select_screen.dart';
import '../../features/legal/privacy_screen.dart';
import '../../features/scan/ai_clean_screen.dart';

part 'app_router.g.dart';

abstract final class Routes {
  static const home = '/';
  static const languageSelect = '/language-select';
  static const scan = '/scan';
  static const crop = '/crop';
  static const enhance = '/enhance';
  static const review = '/review';
  static const export = '/export';
  static const settings = '/settings';
  static const premium = '/premium';
  static const earnPoints = '/premium'; // earn-points gate redirects to premium/remove-ads
  static const batchScan = '/batch-scan';
  static const onboarding = '/onboarding';
  static const privacy = '/privacy';
  static const aiClean = '/ai-clean';
}

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.languageSelect,
        name: 'languageSelect',
        builder: (context, state) => const LanguageSelectScreen(),
      ),
      GoRoute(
        path: Routes.scan,
        name: 'scan',
        builder: (context, state) => const ScanScreen(),
      ),
      GoRoute(
        path: Routes.crop,
        name: 'crop',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return CropScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.enhance,
        name: 'enhance',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return EnhanceScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.review,
        name: 'review',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return ReviewScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.export,
        name: 'export',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return ExportScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: Routes.premium,
        name: 'premium',
        builder: (context, state) => const RemoveAdsScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.privacy,
        name: 'privacy',
        builder: (context, state) => const PrivacyScreen(),
      ),
      GoRoute(
        path: Routes.aiClean,
        name: 'aiClean',
        builder: (context, state) => AiCleanScreen(
          imagePaths: state.extra as List<String>,
        ),
      ),
    ],
  );
}
