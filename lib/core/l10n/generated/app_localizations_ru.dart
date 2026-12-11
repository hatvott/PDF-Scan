// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'PDF Сканер';

  @override
  String get scan => 'Сканировать';

  @override
  String get scanSingle => 'Одиночный скан';

  @override
  String get scanBatch => 'Пакетный скан';

  @override
  String get recentDocs => 'Недавние документы';

  @override
  String get noDocuments => 'Отсканируйте первый документ';

  @override
  String get earnPoints => 'Заработать баллы';

  @override
  String get earnFree => 'Зарабатывайте баллы бесплатно';

  @override
  String get watchAd => 'Смотреть рекламу';

  @override
  String watchAdPoints(int points) {
    return 'Смотреть рекламу · Получить +$pointsб';
  }

  @override
  String get watchClip => 'Смотреть видео';

  @override
  String watchClipPoints(int points) {
    return 'Смотреть клип · Получить +$pointsб';
  }

  @override
  String yourPoints(int points) {
    return '$points б';
  }

  @override
  String get pointsLow => 'Мало баллов — зарабатывайте больше';

  @override
  String get insufficientPoints => 'Недостаточно баллов';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages стр. · −$costб · остаток $remainingб';
  }

  @override
  String get exportSuccess => 'PDF успешно экспортирован!';

  @override
  String get noWatermark => 'Без водяного знака';

  @override
  String pointsSpent(int cost) {
    return 'Потрачено: −$costб';
  }

  @override
  String pointsRemaining(int points) {
    return 'Остаток: $pointsб';
  }

  @override
  String get cropImage => 'Настроить изображение';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Готово';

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
  String get cropRotateLeft => 'Повернуть влево';

  @override
  String get cropRotateRight => 'Повернуть вправо';

  @override
  String get onboardingSlide1Title => 'Ультрабыстрое сканирование';

  @override
  String get onboardingSlide1Body =>
      'Камера автоматически определяет документы, одно нажатие и готово.';

  @override
  String get onboardingSlide2Title => 'Мгновенное улучшение';

  @override
  String get onboardingSlide2Body =>
      'ИИ автоматически повышает резкость, фильтрует цвета, создаёт идеальный PDF.';

  @override
  String get onboardingSlide3Title => 'Бесплатно навсегда';

  @override
  String get onboardingSlide3Body =>
      'Без подписки. Без водяного знака. Документы всегда на вашем устройстве.';

  @override
  String get getStarted => 'Начать';

  @override
  String get skip => 'Пропустить';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get searchLanguage => 'Поиск языка...';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsAutoApprove => 'Автоматически принимать изображения';

  @override
  String get settingsAutoApproveDesc =>
      'Время ожидания перед автоматическим принятием';

  @override
  String get settingsQuality => 'Качество PDF';

  @override
  String get settingsQualityCompact => 'Компактный';

  @override
  String get settingsQualityBalanced => 'Сбалансированный';

  @override
  String get settingsQualityBest => 'Лучшее';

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
  String get proTitle => 'Перейти на Pro';

  @override
  String get proSubtitle => 'Купить один раз, использовать навсегда.';

  @override
  String get proFeatureAds => 'Удалить всю рекламу';

  @override
  String get proFeatureCoins =>
      'Неограниченные баллы — неограниченное сканирование';

  @override
  String get proFeatureAll => 'Все текущие и будущие функции';

  @override
  String get proUpgradeButton => 'Перейти на Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Восстановить покупки';

  @override
  String get proAlreadyPro => 'Вы уже Pro пользователь!';

  @override
  String get proNoHiddenTrial =>
      'Нет скрытого пробного периода. Нет автопродления.';

  @override
  String get batchScanTitle => 'Пакетное сканирование';

  @override
  String batchScanPages(int count) {
    return '$count стр.';
  }

  @override
  String get batchAutoApprove => 'Автоматическое принятие через мгновение...';

  @override
  String get batchApprove => 'Принять';

  @override
  String get batchFinish => 'Завершить';

  @override
  String get batchReviewTitle => 'Проверить страницы';

  @override
  String batchExportButton(int count) {
    return 'Экспорт PDF ($count стр.)';
  }

  @override
  String get aiCleanTitle => 'ИИ-очистка';

  @override
  String get aiCleanProcessing => 'Обработка...';

  @override
  String get aiCleanUseButton => 'Применить';

  @override
  String get aiCleanHint => 'Держите для оригинала · Отпустите для результата';

  @override
  String get earnBalance => 'Текущий баланс';

  @override
  String get earnShortAdTitle => 'Смотреть короткую рекламу (~30 сек)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+$pointsб за просмотр';
  }

  @override
  String get earnClipTitle => 'Смотреть видеоклип (~60 сек)';

  @override
  String earnClipSubtitle(int points) {
    return '+$pointsб за просмотр';
  }

  @override
  String get earnWatchNow => 'Смотреть сейчас';

  @override
  String get earnWatchClip => 'Смотреть клип';

  @override
  String get earnProUpsellTitle => 'Перейти на Pro';

  @override
  String get earnProUpsellSubtitle => 'Неограниченные баллы + без рекламы';

  @override
  String get exportPdf => 'Экспорт PDF';

  @override
  String get exportShare => 'Поделиться';

  @override
  String get exportSave => 'Сохранить на устройство';

  @override
  String get minOnePage => 'Должна быть хотя бы 1 страница';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
