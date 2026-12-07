// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Малюй Кота: Мяу Музика і Звуки';

  @override
  String get appShortName => 'Мяу Музика';

  @override
  String get appTagline => 'Намалюй кота — почуй няв-мелодію';

  @override
  String get skip => 'Пропустити';

  @override
  String get next => 'Далі';

  @override
  String get getStarted => 'Почати';

  @override
  String get onboardingTitle1 => 'Намалюй мелодію';

  @override
  String get onboardingBody1 => 'Перетвори кожен штрих на звук.';

  @override
  String get onboardingFeatureDraw => 'Малюй вільно';

  @override
  String get onboardingFeatureHear => 'Слухай одразу';

  @override
  String get onboardingFeatureFun => 'Твори граючи';

  @override
  String get onboardingTitle2 => 'Створюй по-своєму';

  @override
  String get onboardingBody2 => 'Спробуй плавні лінії або яскраві пікселі.';

  @override
  String get onboardingFeatureSwitch => 'Зміна режиму';

  @override
  String get onboardingTitle3 => 'Зроби своїм';

  @override
  String get onboardingBody3 => 'Обери шаблон, кольори та інструменти.';

  @override
  String get onboardingFeatureTemplates => 'Шаблони';

  @override
  String get onboardingFeatureColors => 'Кольори';

  @override
  String get onboardingFeatureInstruments => 'Інструменти';

  @override
  String get tabHome => 'Головна';

  @override
  String get tabLibrary => 'Бібліотека';

  @override
  String get tabDrafts => 'Чернетки';

  @override
  String get tabSettings => 'Налаштування';

  @override
  String get startCreating => 'Почати творити';

  @override
  String get modeLine => 'Лінія';

  @override
  String get modePixel => 'Піксель';

  @override
  String get sectionTrend => 'У тренді';

  @override
  String get sectionFunIdeas => 'Цікаві ідеї';

  @override
  String get newMelodyTitle => 'Нова мелодія';

  @override
  String get newMelodySubtitle =>
      'Обери режим та інструмент для першого штриха';

  @override
  String get startDrawing => 'Почати малювати';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Усі';

  @override
  String get filterAudioWav => 'Аудіо (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count шт.';
  }

  @override
  String get noExportsTitle => 'Експортів ще немає';

  @override
  String get noExportsBody =>
      'Натисніть «Експорт» у малюнку, щоб зберегти WAV-аудіо або MIDI-ноти.';

  @override
  String get noDraftsTitle => 'Чернеток ще немає';

  @override
  String get noDraftsBody =>
      'Почніть новий малюнок на Головній і збережіть для подальшого редагування.';

  @override
  String get untitledMelody => 'Мелодія без назви';

  @override
  String get sectionGeneral => 'Загальні';

  @override
  String get language => 'Мова';

  @override
  String get chooseLanguage => 'Оберіть мову';

  @override
  String get systemDefaultLanguage => 'Мова системи';

  @override
  String get apply => 'Застосувати';

  @override
  String get sectionSupport => 'Підтримка';

  @override
  String get shareApp => 'Поділитися додатком';

  @override
  String get shareAppText =>
      'Малюй котиків та створюй няв-мелодії з «Малюй Кота: Мяу Музика і Звуки»!';

  @override
  String get privacyPolicy => 'Політика конфіденційності';

  @override
  String appVersion(String version) {
    return 'ВЕРСІЯ ДОДАТКА $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Відкрити «$feature»';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Перегляньте $total коротких відео ($watched/$total готово), щоб назавжди відкрити «$feature».';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'Переглянуто $watched / $total';
  }

  @override
  String get loadingAd => 'Завантаження реклами...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Дивитись коротке відео ($watched/$total)';
  }

  @override
  String get notNow => 'Не зараз';

  @override
  String get rewardWatchFullVideo =>
      'Додивіться відео до кінця, щоб перегляд зарахувався.';

  @override
  String get rewardMobileOnly =>
      'Реклама з винагородою доступна на iOS та Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чудово! Залишилось $count коротких відео до відкриття.',
      one: 'Чудово! Залишилось 1 коротке відео до відкриття.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (перегляньте $total відео для відкриття)';
  }

  @override
  String get exportButton => 'Експорт';

  @override
  String get wobblyLinesOn => 'Живі лінії: увімк.';

  @override
  String get wobblyLinesOff => 'Живі лінії: вимк.';

  @override
  String get gridOn => 'Сітка: увімк.';

  @override
  String get gridOff => 'Сітка: вимк.';

  @override
  String get drawTypeTitle => 'Тип малювання';

  @override
  String get lineSubtitle => 'Вільні штрихи';

  @override
  String get pixelSubtitle => 'Веселі кубики';

  @override
  String get backingBeatsTitle => 'Фонові біти';

  @override
  String get clearAll => 'Очистити все';

  @override
  String get beatDrumKit => 'Ударні';

  @override
  String get beatBass => 'Бас';

  @override
  String get beatArpeggio => 'Арпеджіо';

  @override
  String get drumLayers => 'Шари ударних';

  @override
  String get drumKick => 'Бочка';

  @override
  String get drumSnare => 'Снейр';

  @override
  String get drumClap => 'Оплески';

  @override
  String get drumHiHat => 'Хай-хет';

  @override
  String get drumHiHatEighths => 'Хай-хет 1/8';

  @override
  String get drumOpenHat => 'Відкритий хет';

  @override
  String get drumTom => 'Том';

  @override
  String get keyTitle => 'Тональність';

  @override
  String get musicalScaleTitle => 'Музичний лад';

  @override
  String scaleTooltip(String scale) {
    return 'Лад ($scale)';
  }

  @override
  String get backgroundTitle => 'Фон';

  @override
  String get canvasBackgroundTitle => 'Фон полотна';

  @override
  String get noBackground => 'Без фону';

  @override
  String get bgTabColor => 'Колір';

  @override
  String get bgTabGradient => 'Градієнт';

  @override
  String get bgTabPhoto => 'Фото';

  @override
  String get gallery => 'Галерея';

  @override
  String backgroundNumber(int number) {
    return 'Фон #$number';
  }

  @override
  String get opacity => 'Прозорість';

  @override
  String get eraser => 'Гумка';

  @override
  String get strokeSizeTitle => 'Товщина лінії';

  @override
  String strokeSizeTooltip(String size) {
    return 'Товщина: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Скинути';
  }

  @override
  String get exportSheetTitle => 'Збережіть своє творіння.';

  @override
  String get exportSheetSubtitle =>
      'Усе створюється безпосередньо на пристрої.';

  @override
  String get exportWavTitle => 'Аудіозапис (WAV)';

  @override
  String get exportWavSubtitle => 'Повний луп + шлейф (44,1 кГц)';

  @override
  String get exportMidiTitle => 'Музичні ноти (MIDI)';

  @override
  String get exportMidiSubtitle => 'Стандартний файл .mid для DAW';

  @override
  String get saveDraftTitle => 'Зберегти чернетку';

  @override
  String get saveDraftSubtitle => 'Проєкт збережеться у вкладці Чернетки';

  @override
  String get projectSaved => 'Проєкт збережено';

  @override
  String exportedToLibrary(String format) {
    return '$format експортовано до Бібліотеки';
  }

  @override
  String get share => 'Поділитися';

  @override
  String get refreshDrawingTitle => 'Очистити малюнок?';

  @override
  String get refreshDrawingBody =>
      'Цей малюнок буде стерто. Дію неможливо скасувати.';

  @override
  String get keepIt => 'Залишити';

  @override
  String get clear => 'Очистити';

  @override
  String get exitProjectTitle => 'Вийти з проєкту';

  @override
  String get exitProjectBody => 'Ваш проєкт буде збережено перед виходом.';

  @override
  String get stay => 'Залишитись';

  @override
  String get saveAndExit => 'Зберегти й вийти';

  @override
  String get instSoftKey => 'М’які клавіші';

  @override
  String get instMarimba => 'Маримба';

  @override
  String get instWarmSynth => 'Теплий синт';

  @override
  String get instBells => 'Дзвіночки';

  @override
  String get instPluck => 'Плюк';

  @override
  String get instFlute => 'Флейта';

  @override
  String get instStrings => 'Струнні';

  @override
  String get instChime => 'Передзвін';

  @override
  String get instBass => 'Бас';

  @override
  String get instEightBit => '8-Біт';

  @override
  String get instSynthBass => 'Синт-бас';

  @override
  String get instGuitar => 'Гітара';

  @override
  String get instSaxophone => 'Саксофон';

  @override
  String get brushPen => 'Ручка';

  @override
  String get brushPencil => 'Олівець';

  @override
  String get brushMarker => 'Маркер';

  @override
  String get brushSpray => 'Спрей';

  @override
  String get brushDotted => 'Пунктир';

  @override
  String get brushPaintbrush => 'Пензель';

  @override
  String get sizeExtraSmall => 'Дуже тонкий';

  @override
  String get sizeSmall => 'Тонкий';

  @override
  String get sizeMedium => 'Середній';

  @override
  String get sizeLarge => 'Товстий';

  @override
  String get sizeExtraLarge => 'Дуже товстий';

  @override
  String get sizeHuge => 'Величезний';

  @override
  String get scalePentatonic => 'Пентатоніка';

  @override
  String get scaleMajor => 'Мажор';

  @override
  String get scaleMinor => 'Мінор';

  @override
  String get scaleBlues => 'Блюз';

  @override
  String get scaleChromatic => 'Хроматичний';

  @override
  String get scaleMinorPentatonic => 'Мінорна пентатоніка';

  @override
  String get scaleHarmonicMinor => 'Гармонічний мінор';

  @override
  String get scaleDorian => 'Дорійський';

  @override
  String get scalePhrygian => 'Фригійський';

  @override
  String get scaleLydian => 'Лідійський';

  @override
  String get scaleMixolydian => 'Міксолідійський';

  @override
  String get tplMushroom => 'Грибний поп';

  @override
  String get tplSaucer => 'Летюча тарілка';

  @override
  String get tplSailboat => 'Бриз вітрильника';

  @override
  String get tplPixelArcade => '8-Біт Аркада';

  @override
  String get tplSunsetWaves => 'Хвилі заходу';

  @override
  String get tplStarryChimes => 'Зоряні дзвони';

  @override
  String get tplJazzCat => 'Опівнічний сакс';

  @override
  String get tplPixelHeart => 'Піксельний пульс';

  @override
  String get rateApp => 'Оцінити додаток';

  @override
  String get instMeow => 'Няв';

  @override
  String get instKitty => 'Кошеня';

  @override
  String get instPurrBass => 'Мур-бас';

  @override
  String get tplMeowCat => 'Няв-кіт';

  @override
  String get tplPixelKitty => 'Піксель-котик';
}
