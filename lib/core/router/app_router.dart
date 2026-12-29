import 'package:go_router/go_router.dart';
import '../config/app_flags.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/documents/documents_screen.dart';
import '../../features/scan/camera_screen.dart';
import '../../features/crop/crop_screen.dart';
import '../../features/enhance/enhance_screen.dart';
import '../../features/review/review_pages_screen.dart';
import '../../features/review/batch_review_screen.dart';
import '../../features/enhance/image_filters.dart';
import '../../features/export/export_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/premium/paywall_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/language_select_screen.dart';
import '../../features/settings/privacy_screen.dart';
import '../../features/settings/terms_screen.dart';
import '../../features/crosspromo/more_apps_screen.dart';
import '../../features/scan/ai_clean_screen.dart';
import '../../features/documents/document_detail_screen.dart';

part 'app_router.g.dart';

abstract final class Routes {
  static const home = '/';
  static const languageSelect = '/language-select';
  static const onboarding = '/onboarding';
  static const scan = '/scan';
  static const crop = '/crop';
  static const enhance = '/enhance';
  static const aiClean = '/ai-clean';
  static const review = '/review';
  static const batchReview = '/batch-review';
  // ignore: constant_identifier_names
  static const export_ = '/export';
  static const premium = '/premium';
  static const settings = '/settings';
  static const privacy = '/privacy';
  static const terms = '/terms';
  static const moreApps = '/more-apps';
  static const documentDetail = '/document';
}

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: Routes.home,
    redirect: (context, state) async {
      if (!ref.read(paywallEnabledProvider) &&
          state.uri.path == Routes.premium) {
        return Routes.home;
      }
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
        builder: (context, state) => const CameraScreen(),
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
        builder: (_, state) {
          final e = state.extra;
          if (e is (List<String>, ImageFilter)) {
            return BatchReviewScreen(pages: e.$1, initialFilter: e.$2);
          }
          return BatchReviewScreen(pages: e as List<String>);
        },
      ),
      GoRoute(
        path: Routes.export_,
        name: 'export',
        builder: (context, state) {
          // Batch review passes one list per file; other flows pass one list.
          final extra = state.extra!;
          return ExportScreen(
              autoStart: state.uri.queryParameters['auto'] == '1',
              groups: extra is List<List<String>>
                  ? extra
                  : [extra as List<String>]);
        },
      ),
      GoRoute(
        path: Routes.premium,
        name: 'premium',
        builder: (context, state) => const PaywallScreen(),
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
        path: Routes.moreApps,
        name: 'moreApps',
        builder: (context, state) => const MoreAppsScreen(),
      ),
      GoRoute(
        path: Routes.terms,
        name: 'terms',
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: '${Routes.documentDetail}/:id',
        name: 'documentDetail',
        builder: (_, state) => DocumentDetailScreen(
          documentId: state.pathParameters['id']!,
        ),
      ),
    ],
  );
}
