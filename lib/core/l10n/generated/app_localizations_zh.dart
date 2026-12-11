// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'PDF扫描仪';

  @override
  String get scan => '扫描';

  @override
  String get scanSingle => '单页扫描';

  @override
  String get scanBatch => '批量扫描';

  @override
  String get recentDocs => '最近文件';

  @override
  String get noDocuments => '扫描您的第一个文件';

  @override
  String get earnPoints => '赚取积分';

  @override
  String get earnFree => '免费赚取积分';

  @override
  String get watchAd => '观看广告';

  @override
  String watchAdPoints(int points) {
    return '观看广告 · 获得+$points分';
  }

  @override
  String get watchClip => '观看视频';

  @override
  String watchClipPoints(int points) {
    return '观看视频 · 获得+$points分';
  }

  @override
  String yourPoints(int points) {
    return '$points分';
  }

  @override
  String get pointsLow => '积分不足 — 请赚取更多';

  @override
  String get insufficientPoints => '积分不足';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages页 · −$cost分 · 剩余$remaining分';
  }

  @override
  String get exportSuccess => 'PDF导出成功！';

  @override
  String get noWatermark => '无水印';

  @override
  String pointsSpent(int cost) {
    return '已用：−$cost分';
  }

  @override
  String pointsRemaining(int points) {
    return '剩余：$points分';
  }

  @override
  String get cropImage => '调整图像';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => '完成';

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
  String get cropRotateLeft => '向左旋转';

  @override
  String get cropRotateRight => '向右旋转';

  @override
  String get onboardingSlide1Title => '超快扫描';

  @override
  String get onboardingSlide1Body => '相机自动识别文档，一键完成。';

  @override
  String get onboardingSlide2Title => '即时增强';

  @override
  String get onboardingSlide2Body => 'AI自动锐化、滤色，生成完美PDF。';

  @override
  String get onboardingSlide3Title => '永久免费';

  @override
  String get onboardingSlide3Body => '无订阅，无水印，文档始终保存在设备上。';

  @override
  String get getStarted => '开始';

  @override
  String get skip => '跳过';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get searchLanguage => '搜索语言...';

  @override
  String get continueButton => '继续';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsAutoApprove => '自动批准图像';

  @override
  String get settingsAutoApproveDesc => '自动批准前的等待时间';

  @override
  String get settingsQuality => 'PDF质量';

  @override
  String get settingsQualityCompact => '紧凑';

  @override
  String get settingsQualityBalanced => '均衡';

  @override
  String get settingsQualityBest => '最佳';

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
  String get proTitle => '升级Pro';

  @override
  String get proSubtitle => '一次购买，永久使用。';

  @override
  String get proFeatureAds => '去除所有广告';

  @override
  String get proFeatureCoins => '无限积分 — 无限制扫描';

  @override
  String get proFeatureAll => '所有当前和未来功能';

  @override
  String get proUpgradeButton => '升级Pro — \$2.99';

  @override
  String get proRestorePurchases => '恢复购买';

  @override
  String get proAlreadyPro => '您已是Pro用户！';

  @override
  String get proNoHiddenTrial => '无隐藏试用。无自动续订。';

  @override
  String get batchScanTitle => '批量扫描';

  @override
  String batchScanPages(int count) {
    return '$count页';
  }

  @override
  String get batchAutoApprove => '即将自动批准...';

  @override
  String get batchApprove => '批准';

  @override
  String get batchFinish => '完成';

  @override
  String get batchReviewTitle => '审阅页面';

  @override
  String batchExportButton(int count) {
    return '导出PDF（$count页）';
  }

  @override
  String get aiCleanTitle => 'AI清洁';

  @override
  String get aiCleanProcessing => '处理中...';

  @override
  String get aiCleanUseButton => '使用';

  @override
  String get aiCleanHint => '按住查看原图 · 松开查看结果';

  @override
  String get earnBalance => '当前余额';

  @override
  String get earnShortAdTitle => '观看短广告（约30秒）';

  @override
  String earnShortAdSubtitle(int points) {
    return '每次+$points分';
  }

  @override
  String get earnClipTitle => '观看视频（约60秒）';

  @override
  String earnClipSubtitle(int points) {
    return '每次+$points分';
  }

  @override
  String get earnWatchNow => '立即观看';

  @override
  String get earnWatchClip => '观看视频';

  @override
  String get earnProUpsellTitle => '升级Pro';

  @override
  String get earnProUpsellSubtitle => '无限积分 + 去广告';

  @override
  String get exportPdf => '导出PDF';

  @override
  String get exportShare => '分享';

  @override
  String get exportSave => '保存到设备';

  @override
  String get minOnePage => '必须至少有1页';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
