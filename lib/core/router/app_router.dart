import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/documents/documents_screen.dart';
import '../../features/scan/scan_screen.dart';
import '../../features/scan/batch_scan_screen.dart';
import '../../features/crop/crop_screen.dart';
import '../../features/enhance/enhance_screen.dart';
import '../../features/review/review_pages_screen.dart';
import '../../features/review/batch_review_screen.dart';
import '../../features/export/export_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/premium/remove_ads_screen.dart';
import '../../features/premium/pro_screen.dart';
import '../../features/earn/earn_points_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/language_select_screen.dart';
import '../../features/legal/privacy_screen.dart';
import '../../features/scan/ai_clean_screen.dart';

part 'app_router.g.dart';

abstract final class Routes {
  static const home = '/';
  static const languageSelect = '/language-select';
  static const onboarding = '/onboarding';
  static const scan = '/scan';
  static const batchScan = '/batch-scan';
  static const crop = '/crop';
  static const enhance = '/enhance';
  static const aiClean = '/ai-clean';
  static const review = '/review';
  static const batchReview = '/batch-review';
  // ignore: constant_identifier_names
  static const export_ = '/export';
  static const exportSuccess = '/export/success';
  static const earnPoints = '/earn-points';
  static const pro = '/pro';
  static const premium = '/premium';
  static const settings = '/settings';
  static const privacy = '/privacy';
  static const documentDetail = '/document';
}

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: Routes.home,
    redirect: (context, state) async {
      final prefs = await SharedPreferences.getInstance();
      final firstLaunch = prefs.getBool('first_launch') ?? true;
      if (firstLaunch && state.uri.path == '/') {
        return Routes.languageSelect;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.languageSelect,
        name: 'languageSelect',
        builder: (_, __) => const LanguageSelectScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.scan,
        name: 'scan',
        builder: (context, state) => const ScanScreen(),
      ),
      GoRoute(
        path: Routes.batchScan,
        name: 'batchScan',
        builder: (_, __) => const BatchScanScreen(),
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
        path: Routes.aiClean,
        name: 'aiClean',
        builder: (_, state) => AiCleanScreen(
          imagePaths: state.extra as List<String>,
        ),
      ),
      GoRoute(
        path: Routes.review,
        name: 'review',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return ReviewPagesScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.batchReview,
        name: 'batchReview',
        builder: (_, state) => BatchReviewScreen(pages: state.extra as List<String>),
      ),
      GoRoute(
        path: Routes.export_,
        name: 'export',
        builder: (context, state) {
          final imagePaths = state.extra as List<String>;
          return ExportScreen(imagePaths: imagePaths);
        },
      ),
      GoRoute(
        path: Routes.earnPoints,
        name: 'earnPoints',
        builder: (_, __) => const EarnPointsScreen(),
      ),
      GoRoute(
        path: Routes.pro,
        name: 'pro',
        builder: (_, __) => const ProScreen(),
      ),
      GoRoute(
        path: Routes.premium,
        name: 'premium',
        builder: (context, state) => const RemoveAdsScreen(),
      ),
      GoRoute(
        path: Routes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: Routes.privacy,
        name: 'privacy',
        builder: (context, state) => const PrivacyScreen(),
      ),
      GoRoute(
        path: '${Routes.documentDetail}/:id',
        name: 'documentDetail',
        builder: (_, state) {
          final id = state.pathParameters['id']!;
          // DocumentDetailScreen will be added in Task 12
          return Scaffold(
            appBar: AppBar(title: Text('Document $id')),
            body: const Center(child: Text('Document detail')),
          );
        },
      ),
    ],
  );
}
