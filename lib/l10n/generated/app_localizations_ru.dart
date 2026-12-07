// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Рисуй Кота: Мяу Музыка и Звуки';

  @override
  String get appShortName => 'Мяу Музыка';

  @override
  String get appTagline => 'Нарисуй кота — услышь мяу-мелодию';

  @override
  String get skip => 'Пропустить';

  @override
  String get next => 'Далее';

  @override
  String get getStarted => 'Начать';

  @override
  String get onboardingTitle1 => 'Нарисуй мелодию';

  @override
  String get onboardingBody1 => 'Преврати каждый штрих в музыку.';

  @override
  String get onboardingFeatureDraw => 'Рисуй свободно';

  @override
  String get onboardingFeatureHear => 'Слушай сразу';

  @override
  String get onboardingFeatureFun => 'Твори играя';

  @override
  String get onboardingTitle2 => 'Создавай по-своему';

  @override
  String get onboardingBody2 => 'Попробуй плавные линии или яркие пиксели.';

  @override
  String get onboardingFeatureSwitch => 'Смена режима';

  @override
  String get onboardingTitle3 => 'Сделай по-своему';

  @override
  String get onboardingBody3 => 'Выбирай шаблоны, цвета и инструменты.';

  @override
  String get onboardingFeatureTemplates => 'Шаблоны';

  @override
  String get onboardingFeatureColors => 'Цвета';

  @override
  String get onboardingFeatureInstruments => 'Инструменты';

  @override
  String get tabHome => 'Главная';

  @override
  String get tabLibrary => 'Библиотека';

  @override
  String get tabDrafts => 'Черновики';

  @override
  String get tabSettings => 'Настройки';

  @override
  String get startCreating => 'Начать творить';

  @override
  String get modeLine => 'Линия';

  @override
  String get modePixel => 'Пиксель';

  @override
  String get sectionTrend => 'В тренде';

  @override
  String get sectionFunIdeas => 'Классные идеи';

  @override
  String get newMelodyTitle => 'Новая мелодия';

  @override
  String get newMelodySubtitle =>
      'Выбери режим и инструмент для первого штриха';

  @override
  String get startDrawing => 'Начать рисовать';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Все';

  @override
  String get filterAudioWav => 'Аудио (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count шт.';
  }

  @override
  String get noExportsTitle => 'Пока нет экспортов';

  @override
  String get noExportsBody =>
      'Нажмите «Экспорт» в рисунке, чтобы сохранить WAV-аудио или MIDI-ноты.';

  @override
  String get noDraftsTitle => 'Черновиков пока нет';

  @override
  String get noDraftsBody =>
      'Начните новый рисунок на Главной и сохраните его для продолжения.';

  @override
  String get untitledMelody => 'Мелодия без названия';

  @override
  String get sectionGeneral => 'Основные';

  @override
  String get language => 'Язык';

  @override
  String get chooseLanguage => 'Выберите язык';

  @override
  String get systemDefaultLanguage => 'Язык системы';

  @override
  String get apply => 'Применить';

  @override
  String get sectionSupport => 'Поддержка';

  @override
  String get shareApp => 'Поделиться приложением';

  @override
  String get shareAppText =>
      'Рисуй котиков и создавай мяу-мелодии в приложении «Рисуй Кота: Мяу Музыка и Звуки»!';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String appVersion(String version) {
    return 'ВЕРСИЯ ПРИЛОЖЕНИЯ $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Открыть «$feature»';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Посмотрите $total коротких видео ($watched/$total готово), чтобы открыть «$feature» навсегда.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'Просмотрено $watched / $total';
  }

  @override
  String get loadingAd => 'Загрузка рекламы...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Смотреть короткое видео ($watched/$total)';
  }

  @override
  String get notNow => 'Не сейчас';

  @override
  String get rewardWatchFullVideo =>
      'Досмотрите видео до конца, чтобы просмотр засчитался. Попробуйте снова.';

  @override
  String get rewardMobileOnly =>
      'Реклама с вознаграждением доступна на iOS и Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отлично! Осталось $count коротких видео до открытия.',
      one: 'Отлично! Осталось всего 1 короткое видео до открытия.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (посмотрите $total видео для открытия)';
  }

  @override
  String get exportButton => 'Экспорт';

  @override
  String get wobblyLinesOn => 'Живые линии: вкл.';

  @override
  String get wobblyLinesOff => 'Живые линии: выкл.';

  @override
  String get gridOn => 'Сетка: вкл.';

  @override
  String get gridOff => 'Сетка: выкл.';

  @override
  String get drawTypeTitle => 'Режим рисования';

  @override
  String get lineSubtitle => 'Свободные штрихи';

  @override
  String get pixelSubtitle => 'Весёлые кубики';

  @override
  String get backingBeatsTitle => 'Фоновые биты';

  @override
  String get clearAll => 'Очистить всё';

  @override
  String get beatDrumKit => 'Ударные';

  @override
  String get beatBass => 'Бас';

  @override
  String get beatArpeggio => 'Арпеджио';

  @override
  String get drumLayers => 'Слои ударных';

  @override
  String get drumKick => 'Бочка';

  @override
  String get drumSnare => 'Снейр';

  @override
  String get drumClap => 'Хлопок';

  @override
  String get drumHiHat => 'Хай-хэт';

  @override
  String get drumHiHatEighths => 'Хай-хэт 1/8';

  @override
  String get drumOpenHat => 'Открытый хэт';

  @override
  String get drumTom => 'Том';

  @override
  String get keyTitle => 'Тональность';

  @override
  String get musicalScaleTitle => 'Музыкальный лад';

  @override
  String scaleTooltip(String scale) {
    return 'Лад ($scale)';
  }

  @override
  String get backgroundTitle => 'Фон';

  @override
  String get canvasBackgroundTitle => 'Фон холста';

  @override
  String get noBackground => 'Без фона';

  @override
  String get bgTabColor => 'Цвет';

  @override
  String get bgTabGradient => 'Градиент';

  @override
  String get bgTabPhoto => 'Фото';

  @override
  String get gallery => 'Галерея';

  @override
  String backgroundNumber(int number) {
    return 'Фон #$number';
  }

  @override
  String get opacity => 'Прозрачность';

  @override
  String get eraser => 'Ластик';

  @override
  String get strokeSizeTitle => 'Толщина кисти';

  @override
  String strokeSizeTooltip(String size) {
    return 'Толщина: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Сброс';
  }

  @override
  String get exportSheetTitle => 'Сохраните ваше творение.';

  @override
  String get exportSheetSubtitle => 'Всё создаётся прямо на вашем устройстве.';

  @override
  String get exportWavTitle => 'Аудиозапись (WAV)';

  @override
  String get exportWavSubtitle => 'Полный луп + шлейф (44,1 кГц)';

  @override
  String get exportMidiTitle => 'Музыкальные ноты (MIDI)';

  @override
  String get exportMidiSubtitle => 'Стандартный файл .mid для DAW';

  @override
  String get saveDraftTitle => 'Сохранить черновик';

  @override
  String get saveDraftSubtitle => 'Проект сохранится во вкладке Черновики';

  @override
  String get projectSaved => 'Проект сохранён';

  @override
  String exportedToLibrary(String format) {
    return '$format сохранён в Библиотеку';
  }

  @override
  String get share => 'Поделиться';

  @override
  String get refreshDrawingTitle => 'Очистить холст?';

  @override
  String get refreshDrawingBody =>
      'Этот рисунок будет удалён. Действие нельзя отменить.';

  @override
  String get keepIt => 'Оставить';

  @override
  String get clear => 'Очистить';

  @override
  String get exitProjectTitle => 'Выйти из проекта';

  @override
  String get exitProjectBody => 'Ваш проект будет сохранён перед выходом.';

  @override
  String get stay => 'Остаться';

  @override
  String get saveAndExit => 'Сохранить и выйти';

  @override
  String get instSoftKey => 'Мягкий клавиш.';

  @override
  String get instMarimba => 'Маримба';

  @override
  String get instWarmSynth => 'Тёплый синт';

  @override
  String get instBells => 'Колокольчики';

  @override
  String get instPluck => 'Плюк';

  @override
  String get instFlute => 'Флейта';

  @override
  String get instStrings => 'Струнные';

  @override
  String get instChime => 'Перезвон';

  @override
  String get instBass => 'Бас';

  @override
  String get instEightBit => '8-Бит';

  @override
  String get instSynthBass => 'Синт-бас';

  @override
  String get instGuitar => 'Гитара';

  @override
  String get instSaxophone => 'Саксофон';

  @override
  String get brushPen => 'Ручка';

  @override
  String get brushPencil => 'Карандаш';

  @override
  String get brushMarker => 'Маркер';

  @override
  String get brushSpray => 'Спрей';

  @override
  String get brushDotted => 'Пунктир';

  @override
  String get brushPaintbrush => 'Кисть';

  @override
  String get sizeExtraSmall => 'Очень тонкая';

  @override
  String get sizeSmall => 'Тонкая';

  @override
  String get sizeMedium => 'Средняя';

  @override
  String get sizeLarge => 'Толстая';

  @override
  String get sizeExtraLarge => 'Очень толстая';

  @override
  String get sizeHuge => 'Огромная';

  @override
  String get scalePentatonic => 'Пентатоника';

  @override
  String get scaleMajor => 'Мажор';

  @override
  String get scaleMinor => 'Минор';

  @override
  String get scaleBlues => 'Блюз';

  @override
  String get scaleChromatic => 'Хроматический';

  @override
  String get scaleMinorPentatonic => 'Минорная пентатоника';

  @override
  String get scaleHarmonicMinor => 'Гармонический минор';

  @override
  String get scaleDorian => 'Дорийский';

  @override
  String get scalePhrygian => 'Фригийский';

  @override
  String get scaleLydian => 'Лидийский';

  @override
  String get scaleMixolydian => 'Миксолидийский';

  @override
  String get tplMushroom => 'Грибной поп';

  @override
  String get tplSaucer => 'Летающая тарелка';

  @override
  String get tplSailboat => 'Бриз парусника';

  @override
  String get tplPixelArcade => '8-Бит Аркада';

  @override
  String get tplSunsetWaves => 'Волны заката';

  @override
  String get tplStarryChimes => 'Звёздный звон';

  @override
  String get tplJazzCat => 'Полуночный сакс';

  @override
  String get tplPixelHeart => 'Пиксельный пульс';

  @override
  String get rateApp => 'Оценить приложение';

  @override
  String get instMeow => 'Мяу';

  @override
  String get instKitty => 'Котёнок';

  @override
  String get instPurrBass => 'Мур-бас';

  @override
  String get tplMeowCat => 'Мяу-кот';

  @override
  String get tplPixelKitty => 'Пиксель-котик';
}
