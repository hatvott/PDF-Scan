// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'PDFスキャナー';

  @override
  String get scan => 'スキャン';

  @override
  String get scanSingle => 'シングルスキャン';

  @override
  String get scanBatch => 'バッチスキャン';

  @override
  String get recentDocs => '最近のドキュメント';

  @override
  String get noDocuments => '最初のドキュメントをスキャン';

  @override
  String get earnPoints => 'ポイントを獲得';

  @override
  String get earnFree => '無料でポイントを獲得';

  @override
  String get watchAd => '広告を見る';

  @override
  String watchAdPoints(int points) {
    return '広告を見る · +${points}pt獲得';
  }

  @override
  String get watchClip => '動画を見る';

  @override
  String watchClipPoints(int points) {
    return '動画を見る · +${points}pt獲得';
  }

  @override
  String yourPoints(int points) {
    return '${points}pt';
  }

  @override
  String get pointsLow => 'ポイントが少なくなっています';

  @override
  String get insufficientPoints => 'ポイント不足';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pagesページ · −${cost}pt · 残り${remaining}pt';
  }

  @override
  String get exportSuccess => 'PDFのエクスポートに成功しました！';

  @override
  String get noWatermark => '透かしなし';

  @override
  String pointsSpent(int cost) {
    return '使用済み：−${cost}pt';
  }

  @override
  String pointsRemaining(int points) {
    return '残り：${points}pt';
  }

  @override
  String get cropImage => '画像調整';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => '完了';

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
  String get cropRotateLeft => '左に回転';

  @override
  String get cropRotateRight => '右に回転';

  @override
  String get onboardingSlide1Title => '超高速スキャン';

  @override
  String get onboardingSlide1Body => 'カメラが書類を自動検出、ワンタップで完了。';

  @override
  String get onboardingSlide2Title => '即座に補正';

  @override
  String get onboardingSlide2Body => 'AIが自動でシャープ化、色フィルター、完璧なPDFを生成。';

  @override
  String get onboardingSlide3Title => '永久無料';

  @override
  String get onboardingSlide3Body => 'サブスクなし。透かしなし。書類はデバイス上に保存。';

  @override
  String get getStarted => '始める';

  @override
  String get skip => 'スキップ';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get searchLanguage => '言語を検索...';

  @override
  String get continueButton => '続ける';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsAutoApprove => '画像を自動承認';

  @override
  String get settingsAutoApproveDesc => '自動承認までの待機時間';

  @override
  String get settingsQuality => 'PDF品質';

  @override
  String get settingsQualityCompact => 'コンパクト';

  @override
  String get settingsQualityBalanced => 'バランス';

  @override
  String get settingsQualityBest => '最高品質';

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
  String get proTitle => 'Proにアップグレード';

  @override
  String get proSubtitle => '一度購入して永久に使用。';

  @override
  String get proFeatureAds => 'すべての広告を削除';

  @override
  String get proFeatureCoins => '無制限ポイント — 無制限スキャン';

  @override
  String get proFeatureAll => '現在および将来のすべての機能';

  @override
  String get proUpgradeButton => 'Proにアップグレード — \$2.99';

  @override
  String get proRestorePurchases => '購入を復元';

  @override
  String get proAlreadyPro => 'すでにProユーザーです！';

  @override
  String get proNoHiddenTrial => '隠れたトライアルなし。自動更新なし。';

  @override
  String get batchScanTitle => 'バッチスキャン';

  @override
  String batchScanPages(int count) {
    return '$countページ';
  }

  @override
  String get batchAutoApprove => 'まもなく自動承認...';

  @override
  String get batchApprove => '承認';

  @override
  String get batchFinish => '終了';

  @override
  String get batchReviewTitle => 'ページを確認';

  @override
  String batchExportButton(int count) {
    return 'PDFをエクスポート（$countページ）';
  }

  @override
  String get aiCleanTitle => 'AIクリーン';

  @override
  String get aiCleanProcessing => '処理中...';

  @override
  String get aiCleanUseButton => '使用';

  @override
  String get aiCleanHint => '押し続けてオリジナルを見る · 離して結果を見る';

  @override
  String get earnBalance => '現在の残高';

  @override
  String get earnShortAdTitle => '短い広告を見る（約30秒）';

  @override
  String earnShortAdSubtitle(int points) {
    return '1回あたり+${points}pt';
  }

  @override
  String get earnClipTitle => '動画を見る（約60秒）';

  @override
  String earnClipSubtitle(int points) {
    return '1回あたり+${points}pt';
  }

  @override
  String get earnWatchNow => '今すぐ見る';

  @override
  String get earnWatchClip => '動画を見る';

  @override
  String get earnProUpsellTitle => 'Proにアップグレード';

  @override
  String get earnProUpsellSubtitle => '無制限ポイント + 広告削除';

  @override
  String get exportPdf => 'PDFをエクスポート';

  @override
  String get exportShare => '共有';

  @override
  String get exportSave => 'デバイスに保存';

  @override
  String get minOnePage => '少なくとも1ページ必要です';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
