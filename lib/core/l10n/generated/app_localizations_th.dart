// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'สแกนเนอร์ PDF';

  @override
  String get scan => 'สแกน';

  @override
  String get scanSingle => 'สแกนเดี่ยว';

  @override
  String get scanBatch => 'สแกนชุด';

  @override
  String get recentDocs => 'เอกสารล่าสุด';

  @override
  String get noDocuments => 'สแกนเอกสารแรกของคุณ';

  @override
  String get earnPoints => 'รับคะแนน';

  @override
  String get earnFree => 'รับคะแนนฟรี';

  @override
  String get watchAd => 'ดูโฆษณา';

  @override
  String watchAdPoints(int points) {
    return 'ดูโฆษณา · รับ +$pointsคะแนน';
  }

  @override
  String get watchClip => 'ดูวิดีโอ';

  @override
  String watchClipPoints(int points) {
    return 'ดูคลิป · รับ +$pointsคะแนน';
  }

  @override
  String yourPoints(int points) {
    return '$points คะแนน';
  }

  @override
  String get pointsLow => 'คะแนนน้อย — รับเพิ่มเติม';

  @override
  String get insufficientPoints => 'คะแนนไม่เพียงพอ';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages หน้า · −$costคะแนน · เหลือ $remainingคะแนน';
  }

  @override
  String get exportSuccess => 'ส่งออก PDF สำเร็จ!';

  @override
  String get noWatermark => 'ไม่มีลายน้ำ';

  @override
  String pointsSpent(int cost) {
    return 'ใช้ไป: −$costคะแนน';
  }

  @override
  String pointsRemaining(int points) {
    return 'เหลือ: $pointsคะแนน';
  }

  @override
  String get cropImage => 'ปรับภาพ';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'เสร็จ';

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
  String get cropRotateLeft => 'หมุนซ้าย';

  @override
  String get cropRotateRight => 'หมุนขวา';

  @override
  String get onboardingSlide1Title => 'สแกนเร็วสุดๆ';

  @override
  String get onboardingSlide1Body =>
      'กล้องตรวจจับเอกสารอัตโนมัติ แตะครั้งเดียวก็เสร็จ';

  @override
  String get onboardingSlide2Title => 'ปรับปรุงทันที';

  @override
  String get onboardingSlide2Body =>
      'AI ปรับความคมชัดอัตโนมัติ กรองสี สร้าง PDF ที่สมบูรณ์แบบ';

  @override
  String get onboardingSlide3Title => 'ฟรีตลอดไป';

  @override
  String get onboardingSlide3Body =>
      'ไม่มีค่าบอกรับ ไม่มีลายน้ำ เอกสารอยู่บนอุปกรณ์ของคุณเสมอ';

  @override
  String get getStarted => 'เริ่มต้น';

  @override
  String get skip => 'ข้าม';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get searchLanguage => 'ค้นหาภาษา...';

  @override
  String get continueButton => 'ต่อไป';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsAutoApprove => 'อนุมัติรูปภาพอัตโนมัติ';

  @override
  String get settingsAutoApproveDesc => 'เวลารอก่อนการอนุมัติอัตโนมัติ';

  @override
  String get settingsQuality => 'คุณภาพ PDF';

  @override
  String get settingsQualityCompact => 'กะทัดรัด';

  @override
  String get settingsQualityBalanced => 'สมดุล';

  @override
  String get settingsQualityBest => 'ดีที่สุด';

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
  String get proTitle => 'อัปเกรดเป็น Pro';

  @override
  String get proSubtitle => 'ซื้อครั้งเดียว ใช้ตลอดไป';

  @override
  String get proFeatureAds => 'ลบโฆษณาทั้งหมด';

  @override
  String get proFeatureCoins => 'คะแนนไม่จำกัด — สแกนไม่จำกัด';

  @override
  String get proFeatureAll => 'ฟีเจอร์ทั้งหมดในปัจจุบันและอนาคต';

  @override
  String get proUpgradeButton => 'อัปเกรดเป็น Pro — \$2.99';

  @override
  String get proRestorePurchases => 'กู้คืนการซื้อ';

  @override
  String get proAlreadyPro => 'คุณเป็น Pro แล้ว!';

  @override
  String get proNoHiddenTrial =>
      'ไม่มีช่วงทดลองซ่อนอยู่ ไม่มีการต่ออายุอัตโนมัติ';

  @override
  String get batchScanTitle => 'สแกนชุด';

  @override
  String batchScanPages(int count) {
    return '$count หน้า';
  }

  @override
  String get batchAutoApprove => 'อนุมัติอัตโนมัติในไม่ช้า...';

  @override
  String get batchApprove => 'อนุมัติ';

  @override
  String get batchFinish => 'เสร็จสิ้น';

  @override
  String get batchReviewTitle => 'ตรวจสอบหน้า';

  @override
  String batchExportButton(int count) {
    return 'ส่งออก PDF ($count หน้า)';
  }

  @override
  String get aiCleanTitle => 'AI ทำความสะอาด';

  @override
  String get aiCleanProcessing => 'กำลังประมวลผล...';

  @override
  String get aiCleanUseButton => 'ใช้';

  @override
  String get aiCleanHint => 'กดค้างเพื่อดูต้นฉบับ · ปล่อยเพื่อดูผลลัพธ์';

  @override
  String get earnBalance => 'ยอดคงเหลือปัจจุบัน';

  @override
  String get earnShortAdTitle => 'ดูโฆษณาสั้น (~30 วิ)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+$pointsคะแนนต่อครั้ง';
  }

  @override
  String get earnClipTitle => 'ดูคลิปวิดีโอ (~60 วิ)';

  @override
  String earnClipSubtitle(int points) {
    return '+$pointsคะแนนต่อครั้ง';
  }

  @override
  String get earnWatchNow => 'ดูเลย';

  @override
  String get earnWatchClip => 'ดูคลิป';

  @override
  String get earnProUpsellTitle => 'อัปเกรดเป็น Pro';

  @override
  String get earnProUpsellSubtitle => 'คะแนนไม่จำกัด + ไม่มีโฆษณา';

  @override
  String get exportPdf => 'ส่งออก PDF';

  @override
  String get exportShare => 'แชร์';

  @override
  String get exportSave => 'บันทึกลงอุปกรณ์';

  @override
  String get minOnePage => 'ต้องมีอย่างน้อย 1 หน้า';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
