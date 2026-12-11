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
  String get exportSuccess => 'PDF导出成功！';

  @override
  String get noWatermark => '无水印';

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
  String batchScanPages(int count) {
    return '$count页';
  }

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
  String get exportPdf => '导出PDF';

  @override
  String get exportShare => '分享';

  @override
  String get exportSave => '保存到设备';

  @override
  String get minOnePage => '必须至少有1页';

  @override
  String get scanFailed => 'Scan failed. Please try again.';

  @override
  String discardBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Discard $count scanned pages?',
      one: 'Discard 1 scanned page?',
    );
    return '$_temp0';
  }

  @override
  String get discard => 'Discard';

  @override
  String get exportQualitySection => 'Quality';

  @override
  String get exportSummarySection => 'Summary';

  @override
  String get exportPagesLabel => 'Pages';

  @override
  String get exportEstimatedSize => 'Estimated size';

  @override
  String get exportSaveAndShare => 'Save & Share';

  @override
  String get exportBuilding => 'Creating PDF…';

  @override
  String get exportFailed => 'Export failed. Please try again.';

  @override
  String get presetBest => 'Best Quality';

  @override
  String get presetBalanced => 'Balanced';

  @override
  String get presetSmall => 'Small File';

  @override
  String get presetEmail => 'Email Size';

  @override
  String presetTotalCaption(String size) {
    return '~$size total';
  }

  @override
  String get splitHere => 'Split here';

  @override
  String get splitNewFile => 'New file starts here';

  @override
  String exportFiles(int count) {
    return 'Export $count PDF files';
  }

  @override
  String pdfFileCount(int count) {
    return '$count PDF files';
  }

  @override
  String get presetUnder2mb => 'Under 2 MB';

  @override
  String get presetUnder5mb => 'Under 5 MB';

  @override
  String get presetCapCaption => 'Limit per file';

  @override
  String get sizeLimitMissed =>
      'Too many pages to fit the size limit. Split into more files.';
}
