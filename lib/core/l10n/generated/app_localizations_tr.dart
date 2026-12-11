// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'PDF Tarayıcı';

  @override
  String get scan => 'Tara';

  @override
  String get scanSingle => 'Tekli Tarama';

  @override
  String get scanBatch => 'Toplu Tarama';

  @override
  String get recentDocs => 'Son Belgeler';

  @override
  String get noDocuments => 'İlk belgenizi tarayın';

  @override
  String get earnPoints => 'Puan kazan';

  @override
  String get earnFree => 'Ücretsiz puan kazan';

  @override
  String get watchAd => 'Reklam izle';

  @override
  String watchAdPoints(int points) {
    return 'Reklam izle · +${points}puan kazan';
  }

  @override
  String get watchClip => 'Video izle';

  @override
  String watchClipPoints(int points) {
    return 'Klip izle · +${points}puan kazan';
  }

  @override
  String yourPoints(int points) {
    return '$points puan';
  }

  @override
  String get pointsLow => 'Puan az — daha fazla kazan';

  @override
  String get insufficientPoints => 'Yetersiz puan';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages sayfa · −${cost}puan · kalan ${remaining}puan';
  }

  @override
  String get exportSuccess => 'PDF başarıyla dışa aktarıldı!';

  @override
  String get noWatermark => 'Filigran yok';

  @override
  String pointsSpent(int cost) {
    return 'Harcanan: −${cost}puan';
  }

  @override
  String pointsRemaining(int points) {
    return 'Kalan: ${points}puan';
  }

  @override
  String get cropImage => 'Görüntüyü ayarla';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Bitti';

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
  String get cropRotateLeft => 'Sola döndür';

  @override
  String get cropRotateRight => 'Sağa döndür';

  @override
  String get onboardingSlide1Title => 'Ultra hızlı tarama';

  @override
  String get onboardingSlide1Body =>
      'Kamera belgeleri otomatik algılar, tek dokunuş ve bitti.';

  @override
  String get onboardingSlide2Title => 'Anında iyileştirme';

  @override
  String get onboardingSlide2Body =>
      'AI otomatik olarak netleştirir, renkleri filtreler, mükemmel PDF üretir.';

  @override
  String get onboardingSlide3Title => 'Sonsuza kadar ücretsiz';

  @override
  String get onboardingSlide3Body =>
      'Abonelik yok. Filigran yok. Belgeler her zaman cihazınızda kalır.';

  @override
  String get getStarted => 'Başla';

  @override
  String get skip => 'Atla';

  @override
  String get selectLanguage => 'Dil seçin';

  @override
  String get searchLanguage => 'Dil ara...';

  @override
  String get continueButton => 'Devam';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsAutoApprove => 'Görüntüleri otomatik onayla';

  @override
  String get settingsAutoApproveDesc => 'Otomatik onaydan önce bekleme süresi';

  @override
  String get settingsQuality => 'PDF Kalitesi';

  @override
  String get settingsQualityCompact => 'Kompakt';

  @override
  String get settingsQualityBalanced => 'Dengeli';

  @override
  String get settingsQualityBest => 'En iyi';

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
  String get proTitle => 'Pro\'ya Yükselt';

  @override
  String get proSubtitle => 'Bir kez satın al, sonsuza kadar kullan.';

  @override
  String get proFeatureAds => 'Tüm reklamları kaldır';

  @override
  String get proFeatureCoins => 'Sınırsız puan — sınırsız tarama';

  @override
  String get proFeatureAll => 'Tüm mevcut ve gelecek özellikler';

  @override
  String get proUpgradeButton => 'Pro\'ya Yükselt — \$2.99';

  @override
  String get proRestorePurchases => 'Satın almaları geri yükle';

  @override
  String get proAlreadyPro => 'Zaten Pro kullanıcısısınız!';

  @override
  String get proNoHiddenTrial => 'Gizli deneme yok. Otomatik yenileme yok.';

  @override
  String get batchScanTitle => 'Toplu Tarama';

  @override
  String batchScanPages(int count) {
    return '$count sayfa';
  }

  @override
  String get batchAutoApprove => 'Otomatik onaylama yakında...';

  @override
  String get batchApprove => 'Onayla';

  @override
  String get batchFinish => 'Bitir';

  @override
  String get batchReviewTitle => 'Sayfaları gözden geçir';

  @override
  String batchExportButton(int count) {
    return 'PDF\'yi dışa aktar ($count sayfa)';
  }

  @override
  String get aiCleanTitle => 'AI Temizleme';

  @override
  String get aiCleanProcessing => 'İşleniyor...';

  @override
  String get aiCleanUseButton => 'Kullan';

  @override
  String get aiCleanHint =>
      'Orijinali görmek için basılı tut · Sonucu görmek için bırak';

  @override
  String get earnBalance => 'Mevcut bakiye';

  @override
  String get earnShortAdTitle => 'Kısa reklam izle (~30 sn)';

  @override
  String earnShortAdSubtitle(int points) {
    return 'Görüntüleme başına +${points}puan';
  }

  @override
  String get earnClipTitle => 'Video klip izle (~60 sn)';

  @override
  String earnClipSubtitle(int points) {
    return 'Görüntüleme başına +${points}puan';
  }

  @override
  String get earnWatchNow => 'Şimdi izle';

  @override
  String get earnWatchClip => 'Klip izle';

  @override
  String get earnProUpsellTitle => 'Pro\'ya Yükselt';

  @override
  String get earnProUpsellSubtitle => 'Sınırsız puan + reklam yok';

  @override
  String get exportPdf => 'PDF\'yi dışa aktar';

  @override
  String get exportShare => 'Paylaş';

  @override
  String get exportSave => 'Cihaza kaydet';

  @override
  String get minOnePage => 'En az 1 sayfa olmalı';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
