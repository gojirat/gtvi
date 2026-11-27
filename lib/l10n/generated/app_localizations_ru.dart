// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'VI6: Читы и Карта GTA 6';

  @override
  String get tabHome => 'Главная';

  @override
  String get tabMap => 'Карта';

  @override
  String get tabCheats => 'Читы';

  @override
  String get tabSaved => 'Сохран.';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get leonidaGuide => 'ГИД ПО ЛЕОНИДЕ';

  @override
  String get searchPlaceholder => 'Поиск авто, оружия, читов, точек…';

  @override
  String get exploreLeonida => 'Регионы Леониды';

  @override
  String get exploreLeonidaSub => 'Нажмите на регион для перехода на карту';

  @override
  String get openMap => 'На карту';

  @override
  String get catalogue => 'Каталог';

  @override
  String get catalogueSub => '14 разделов • Полный справочник';

  @override
  String get collected => 'Собрано';

  @override
  String get saved => 'Сохранено';

  @override
  String get myPins => 'Мои метки';

  @override
  String get chapter => 'Глава';

  @override
  String get cheatCodes => 'ЧИТ-КОДЫ';

  @override
  String get searchCheatsHint => 'Поиск читов (бессмертие, розыск, авто…)';

  @override
  String get trophyFootnote =>
      'Читы не сохраняются и отключают трофеи на текущую сессию.';

  @override
  String get howCheatsWork => 'КАК РАБОТАЮТ ЧИТЫ';

  @override
  String get copySequence => 'Копировать код';

  @override
  String get details => 'Подробнее';

  @override
  String get myStuff => 'МОЯ КОЛЛЕКЦИЯ';

  @override
  String get collection => 'Коллекция';

  @override
  String get profileAndSettings => 'ПРОФИЛЬ И НАСТРОЙКИ';

  @override
  String get gameSetup => 'Настройки игры';

  @override
  String get consoleController => 'Консоль / Геймпад';

  @override
  String get editionOwned => 'Издание';

  @override
  String get protagonistPref => 'Персонаж';

  @override
  String get storyProgress => 'Прогресс сюжета';

  @override
  String get alwaysRevealSpoilers => 'Всегда показывать спойлеры';

  @override
  String get language => 'Язык';

  @override
  String get systemDefault => 'Системный';

  @override
  String get communitySpawns => 'Точки сообщества';

  @override
  String get submitSpawn => 'Добавить точку на карту';

  @override
  String get mySubmissions => 'Мои точки';

  @override
  String get appAndData => 'Приложение и данные';

  @override
  String get replayTour => 'Повторить обучение';

  @override
  String get resetLocalData => 'Сбросить данные';

  @override
  String get skipIntro => 'Пропустить';

  @override
  String get continueLabel => 'ДАЛЕЕ';

  @override
  String get startExploring => 'НАЧАТЬ';

  @override
  String get onboardingHeroTitle => 'ВСЯ ЛЕОНИДА В ОДНОМ МЕСТЕ';

  @override
  String get onboardingHeroBody =>
      'Точки спавна, коллекционки, читы, машины и оружие. Разблокируй бонусы бесплатно за просмотр видео.';

  @override
  String get onboardingMapTitle => 'КАРТА, ФИЛЬТРЫ И СВОИ МЕТКИ';

  @override
  String get onboardingMapBody =>
      'Исследуй всю Леониду от горы Калага до островов Кис и ставь цветные метки.';

  @override
  String get onboardingCollectTitle => 'ПРОГРЕСС НА 100%';

  @override
  String get onboardingCollectBody =>
      'Сохраняй читы, транспорт, животных и защищайся от спойлеров.';

  @override
  String get pickYourConsole => 'ВЫБЕРИ КОНСОЛЬ';

  @override
  String get yourEdition => 'ТВОЁ ИЗДАНИЕ';

  @override
  String get rewardedUnlocksTitle => 'БЕСПЛАТНАЯ РАЗБЛОКИРОВКА';

  @override
  String get rewardedUnlocksSub =>
      'Без покупок — посмотри 3 коротких видео, чтобы открыть навсегда';

  @override
  String watchVideoProgress(int watched, int required) {
    return 'Смотреть видео ($watched/$required)';
  }

  @override
  String get unlockedPermanently => 'Открыто навсегда';

  @override
  String get freeLimitReachedTitle => 'Достигнут бесплатный лимит';

  @override
  String freeLimitReachedBody(int limit, int remaining) {
    return 'Достигнут лимит ($limit). Посмотри ещё $remaining видео, чтобы открыть бесплатно навсегда.';
  }

  @override
  String get adPolicyNotice =>
      '100% добровольно: прогресс сохраняется после каждого видео (0/3 → 3/3) и не сгорает.';

  @override
  String get adRoutingLabel => 'Маршрутизация рекламы';

  @override
  String get perkUnlimitedSavesTitle => 'Безлимитные закладки и коллекция';

  @override
  String get perkUnlimitedSavesDesc =>
      'Сохраняй авто, оружие, точки и читы без ограничений (бесплатно: 5)';

  @override
  String get perkUnlimitedPinsTitle => 'Безлимитные личные метки';

  @override
  String get perkUnlimitedPinsDesc =>
      'Ставь сколько угодно цветных меток на карте (бесплатно: 3)';

  @override
  String get perkShareCardsTitle => 'Голографические карточки';

  @override
  String get perkShareCardsDesc => 'Открой стили Ocean Neon и Sunset Gold';

  @override
  String get perkMapFiltersTitle => 'Pro-фильтры и свои точки';

  @override
  String get perkMapFiltersDesc =>
      'Скрывай найденное и добавляй собственные точки спавна';

  @override
  String get loadingAd => 'Загрузка видео…';

  @override
  String get adUnavailable =>
      'Видео сейчас недоступно. Проверьте сеть и попробуйте снова.';

  @override
  String videoProgressSaved(int watched, int required) {
    return 'Прогресс сохранён! Просмотрено $watched/$required.';
  }

  @override
  String get perkUnlockedToast => 'Функция открыта навсегда!';

  @override
  String get mapFilters => 'ФИЛЬТРЫ КАРТЫ';

  @override
  String get showAll => 'Показать все';

  @override
  String get hideAll => 'Скрыть все';

  @override
  String get longPressToPin => 'Удерживайте для метки';

  @override
  String get shareCard => 'КАРТОЧКА';

  @override
  String get copyAndShare => 'КОПИРОВАТЬ И ПОДЕЛИТЬСЯ';

  @override
  String get spoilerShield => 'ЗАЩИТА ОТ СПОЙЛЕРОВ';

  @override
  String get tapToReveal => 'Нажмите, чтобы открыть';

  @override
  String get gotIt => 'ПОНЯТНО';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'СОХРАНИТЬ';

  @override
  String get rateTitle => 'Нравится VI6?';

  @override
  String get rateBody => 'Ваша оценка 5 звёзд помогает другим игрокам Леониды!';

  @override
  String get rateNow => 'Оценить на 5 ★';

  @override
  String get rateLater => 'Позже';

  @override
  String get rateMenuLabel => 'Оценить VI6';
}
