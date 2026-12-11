// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'PDF 스캐너';

  @override
  String get scan => '스캔';

  @override
  String get scanSingle => '단일 스캔';

  @override
  String get scanBatch => '일괄 스캔';

  @override
  String get recentDocs => '최근 문서';

  @override
  String get noDocuments => '첫 번째 문서를 스캔하세요';

  @override
  String get earnPoints => '포인트 적립';

  @override
  String get earnFree => '무료로 포인트 적립';

  @override
  String get watchAd => '광고 보기';

  @override
  String watchAdPoints(int points) {
    return '광고 보기 · +${points}pt 획득';
  }

  @override
  String get watchClip => '동영상 보기';

  @override
  String watchClipPoints(int points) {
    return '클립 보기 · +${points}pt 획득';
  }

  @override
  String yourPoints(int points) {
    return '${points}pt';
  }

  @override
  String get pointsLow => '포인트 부족 — 더 적립하세요';

  @override
  String get insufficientPoints => '포인트 부족';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages페이지 · −${cost}pt · 잔여 ${remaining}pt';
  }

  @override
  String get exportSuccess => 'PDF 내보내기 성공!';

  @override
  String get noWatermark => '워터마크 없음';

  @override
  String pointsSpent(int cost) {
    return '사용: −${cost}pt';
  }

  @override
  String pointsRemaining(int points) {
    return '잔여: ${points}pt';
  }

  @override
  String get cropImage => '이미지 조정';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => '완료';

  @override
  String get next => 'Next';

  @override
  String get addPage => 'Add Page';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get sponsored => 'Sponsored';

  @override
  String get adLoading => 'Ad loading...';

  @override
  String get cropRotateLeft => '왼쪽으로 회전';

  @override
  String get cropRotateRight => '오른쪽으로 회전';

  @override
  String get onboardingSlide1Title => '초고속 스캔';

  @override
  String get onboardingSlide1Body => '카메라가 자동으로 문서를 감지, 한 번의 탭으로 완료.';

  @override
  String get onboardingSlide2Title => '즉각적인 보정';

  @override
  String get onboardingSlide2Body => 'AI가 자동으로 선명하게, 색상 필터, 완벽한 PDF 생성.';

  @override
  String get onboardingSlide3Title => '영구 무료';

  @override
  String get onboardingSlide3Body => '구독 없음. 워터마크 없음. 문서는 항상 기기에 저장.';

  @override
  String get getStarted => '시작하기';

  @override
  String get skip => '건너뛰기';

  @override
  String get selectLanguage => '언어 선택';

  @override
  String get searchLanguage => '언어 검색...';

  @override
  String get continueButton => '계속';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsAutoApprove => '이미지 자동 승인';

  @override
  String get settingsAutoApproveDesc => '자동 승인 전 대기 시간';

  @override
  String get settingsQuality => 'PDF 품질';

  @override
  String get settingsQualityCompact => '소형';

  @override
  String get settingsQualityBalanced => '균형';

  @override
  String get settingsQualityBest => '최고';

  @override
  String get settingsPreferences => 'Preferences';

  @override
  String get settingsPremiumSection => 'Premium';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsRemoveAds => 'Remove Ads';

  @override
  String get settingsRemoveAdsDesc => 'One-time purchase · No subscription';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsContactSupport => 'Contact Support';

  @override
  String get settingsEmailCopied => 'Email copied to clipboard';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get document => 'Document';

  @override
  String get documentNotFound => 'Document not found';

  @override
  String get deleteDocTitle => 'Delete document?';

  @override
  String deleteDocBody(String name) {
    return 'Delete \"$name\" permanently.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'Pro로 업그레이드';

  @override
  String get proSubtitle => '한 번 구매, 영구 사용.';

  @override
  String get proFeatureAds => '모든 광고 제거';

  @override
  String get proFeatureCoins => '무제한 포인트 — 무제한 스캔';

  @override
  String get proFeatureAll => '현재 및 미래의 모든 기능';

  @override
  String get proUpgradeButton => 'Pro 업그레이드 — \$2.99';

  @override
  String get proRestorePurchases => '구매 복원';

  @override
  String get proAlreadyPro => '이미 Pro 사용자입니다!';

  @override
  String get proNoHiddenTrial => '숨겨진 체험판 없음. 자동 갱신 없음.';

  @override
  String get batchScanTitle => '일괄 스캔';

  @override
  String batchScanPages(int count) {
    return '$count페이지';
  }

  @override
  String get batchAutoApprove => '곧 자동 승인됩니다...';

  @override
  String get batchApprove => '승인';

  @override
  String get batchFinish => '완료';

  @override
  String get batchReviewTitle => '페이지 검토';

  @override
  String batchExportButton(int count) {
    return 'PDF 내보내기 ($count페이지)';
  }

  @override
  String get aiCleanTitle => 'AI 클린';

  @override
  String get aiCleanProcessing => '처리 중...';

  @override
  String get aiCleanUseButton => '사용';

  @override
  String get aiCleanHint => '누르고 있으면 원본 · 떼면 결과 보기';

  @override
  String get earnBalance => '현재 잔액';

  @override
  String get earnShortAdTitle => '짧은 광고 보기 (~30초)';

  @override
  String earnShortAdSubtitle(int points) {
    return '1회당 +${points}pt';
  }

  @override
  String get earnClipTitle => '동영상 보기 (~60초)';

  @override
  String earnClipSubtitle(int points) {
    return '1회당 +${points}pt';
  }

  @override
  String get earnWatchNow => '지금 보기';

  @override
  String get earnWatchClip => '클립 보기';

  @override
  String get earnProUpsellTitle => 'Pro 업그레이드';

  @override
  String get earnProUpsellSubtitle => '무제한 포인트 + 광고 제거';

  @override
  String get exportPdf => 'PDF 내보내기';

  @override
  String get exportShare => '공유';

  @override
  String get exportSave => '기기에 저장';

  @override
  String get minOnePage => '최소 1페이지 필요';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
