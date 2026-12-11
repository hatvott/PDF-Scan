// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Pemindai PDF';

  @override
  String get scan => 'Pindai';

  @override
  String get scanSingle => 'Pindai tunggal';

  @override
  String get scanBatch => 'Pindai massal';

  @override
  String get recentDocs => 'Dokumen terbaru';

  @override
  String get noDocuments => 'Pindai dokumen pertama Anda';

  @override
  String get earnPoints => 'Dapatkan poin';

  @override
  String get earnFree => 'Dapatkan poin gratis';

  @override
  String get watchAd => 'Tonton iklan';

  @override
  String watchAdPoints(int points) {
    return 'Tonton iklan · Dapatkan +${points}poin';
  }

  @override
  String get watchClip => 'Tonton video';

  @override
  String watchClipPoints(int points) {
    return 'Tonton klip · Dapatkan +${points}poin';
  }

  @override
  String yourPoints(int points) {
    return '$points poin';
  }

  @override
  String get pointsLow => 'Poin rendah — dapatkan lebih banyak';

  @override
  String get insufficientPoints => 'Poin tidak cukup';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages halaman · −${cost}poin · sisa ${remaining}poin';
  }

  @override
  String get exportSuccess => 'PDF berhasil diekspor!';

  @override
  String get noWatermark => 'Tanpa tanda air';

  @override
  String pointsSpent(int cost) {
    return 'Digunakan: −${cost}poin';
  }

  @override
  String pointsRemaining(int points) {
    return 'Sisa: ${points}poin';
  }

  @override
  String get cropImage => 'Sesuaikan gambar';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Selesai';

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
  String get cropRotateLeft => 'Putar ke kiri';

  @override
  String get cropRotateRight => 'Putar ke kanan';

  @override
  String get onboardingSlide1Title => 'Pemindaian ultra cepat';

  @override
  String get onboardingSlide1Body =>
      'Kamera mendeteksi dokumen secara otomatis, satu ketukan dan selesai.';

  @override
  String get onboardingSlide2Title => 'Peningkatan instan';

  @override
  String get onboardingSlide2Body =>
      'AI mempertajam secara otomatis, menyaring warna, menghasilkan PDF sempurna.';

  @override
  String get onboardingSlide3Title => 'Gratis selamanya';

  @override
  String get onboardingSlide3Body =>
      'Tanpa langganan. Tanpa tanda air. Dokumen selalu tersimpan di perangkat Anda.';

  @override
  String get getStarted => 'Mulai';

  @override
  String get skip => 'Lewati';

  @override
  String get selectLanguage => 'Pilih bahasa';

  @override
  String get searchLanguage => 'Cari bahasa...';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsAutoApprove => 'Setujui gambar secara otomatis';

  @override
  String get settingsAutoApproveDesc =>
      'Waktu tunggu sebelum persetujuan otomatis';

  @override
  String get settingsQuality => 'Kualitas PDF';

  @override
  String get settingsQualityCompact => 'Kompak';

  @override
  String get settingsQualityBalanced => 'Seimbang';

  @override
  String get settingsQualityBest => 'Terbaik';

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
  String get proTitle => 'Upgrade ke Pro';

  @override
  String get proSubtitle => 'Beli sekali, gunakan selamanya.';

  @override
  String get proFeatureAds => 'Hapus semua iklan';

  @override
  String get proFeatureCoins => 'Poin tak terbatas — pemindaian tak terbatas';

  @override
  String get proFeatureAll => 'Semua fitur saat ini dan masa depan';

  @override
  String get proUpgradeButton => 'Upgrade ke Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Pulihkan pembelian';

  @override
  String get proAlreadyPro => 'Anda sudah Pro!';

  @override
  String get proNoHiddenTrial =>
      'Tanpa uji coba tersembunyi. Tanpa perpanjangan otomatis.';

  @override
  String get batchScanTitle => 'Pindai massal';

  @override
  String batchScanPages(int count) {
    return '$count halaman';
  }

  @override
  String get batchAutoApprove => 'Persetujuan otomatis sebentar lagi...';

  @override
  String get batchApprove => 'Setujui';

  @override
  String get batchFinish => 'Selesai';

  @override
  String get batchReviewTitle => 'Tinjau halaman';

  @override
  String batchExportButton(int count) {
    return 'Ekspor PDF ($count halaman)';
  }

  @override
  String get aiCleanTitle => 'Pembersihan AI';

  @override
  String get aiCleanProcessing => 'Memproses...';

  @override
  String get aiCleanUseButton => 'Gunakan';

  @override
  String get aiCleanHint =>
      'Tahan untuk melihat asli · Lepas untuk melihat hasil';

  @override
  String get earnBalance => 'Saldo saat ini';

  @override
  String get earnShortAdTitle => 'Tonton iklan singkat (~30 dtk)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}poin per penayangan';
  }

  @override
  String get earnClipTitle => 'Tonton klip video (~60 dtk)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}poin per penayangan';
  }

  @override
  String get earnWatchNow => 'Tonton sekarang';

  @override
  String get earnWatchClip => 'Tonton klip';

  @override
  String get earnProUpsellTitle => 'Upgrade ke Pro';

  @override
  String get earnProUpsellSubtitle => 'Poin tak terbatas + tanpa iklan';

  @override
  String get exportPdf => 'Ekspor PDF';

  @override
  String get exportShare => 'Bagikan';

  @override
  String get exportSave => 'Simpan ke perangkat';

  @override
  String get minOnePage => 'Harus memiliki setidaknya 1 halaman';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
