// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: صدای میو گربه';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'گربه بکشید و ملودی میو بشنوید';

  @override
  String get skip => 'رد کردن';

  @override
  String get next => 'بعدی';

  @override
  String get getStarted => 'شروع کنید';

  @override
  String get onboardingTitle1 => 'یک ملودی بکش';

  @override
  String get onboardingBody1 => 'هر خط را به صدا تبدیل کن.';

  @override
  String get onboardingFeatureDraw => 'آزادانه بکش';

  @override
  String get onboardingFeatureHear => 'فوراً بشنو';

  @override
  String get onboardingFeatureFun => 'لذت ببر';

  @override
  String get onboardingTitle2 => 'به سبک خودت بساز';

  @override
  String get onboardingBody2 =>
      'خطوط روان یا پیکسل‌های سرگرم‌کننده را امتحان کن.';

  @override
  String get onboardingFeatureSwitch => 'تغییر حالت';

  @override
  String get onboardingTitle3 => 'شخصی‌سازی کن';

  @override
  String get onboardingBody3 => 'الگو، رنگ‌ها و سازها را انتخاب کن.';

  @override
  String get onboardingFeatureTemplates => 'الگوها';

  @override
  String get onboardingFeatureColors => 'رنگ‌ها';

  @override
  String get onboardingFeatureInstruments => 'سازها';

  @override
  String get tabHome => 'خانه';

  @override
  String get tabLibrary => 'کتابخانه';

  @override
  String get tabDrafts => 'پیش‌نویس‌ها';

  @override
  String get tabSettings => 'تنظیمات';

  @override
  String get startCreating => 'شروع ساخت';

  @override
  String get modeLine => 'خط';

  @override
  String get modePixel => 'پیکسل';

  @override
  String get sectionTrend => 'پرطرفدار';

  @override
  String get sectionFunIdeas => 'ایده‌های جالب';

  @override
  String get newMelodyTitle => 'ملودی جدید';

  @override
  String get newMelodySubtitle => 'برای اولین خط، حالت و ساز را انتخاب کن';

  @override
  String get startDrawing => 'شروع نقاشی';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'همه';

  @override
  String get filterAudioWav => 'صدا (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count مورد';
  }

  @override
  String get noExportsTitle => 'هنوز خروجی گرفته نشده';

  @override
  String get noExportsBody =>
      'در صفحه نقاشی روی خروجی بزن تا فایل WAV یا MIDI ذخیره شود.';

  @override
  String get noDraftsTitle => 'هنوز پیش‌نویسی ذخیره نشده';

  @override
  String get noDraftsBody =>
      'از خانه یک نقاشی جدید شروع کن و برای ویرایش بعدی ذخیره کن.';

  @override
  String get untitledMelody => 'ملودی بدون عنوان';

  @override
  String get sectionGeneral => 'عمومی';

  @override
  String get language => 'زبان';

  @override
  String get chooseLanguage => 'انتخاب زبان';

  @override
  String get systemDefaultLanguage => 'پیش‌فرض سیستم';

  @override
  String get apply => 'اعمال';

  @override
  String get sectionSupport => 'پشتیبانی';

  @override
  String get shareApp => 'اشتراک‌گذاری برنامه';

  @override
  String get shareAppText =>
      'با Draw Cat Music: صدای میو گربه نقاشی بکشید و آهنگ میو بسازید!';

  @override
  String get privacyPolicy => 'حریم خصوصی';

  @override
  String appVersion(String version) {
    return 'نسخه برنامه $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'باز کردن $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '$total ویدیوی کوتاه ببینید ($watched/$total انجام شده) تا $feature برای همیشه باز شود.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total مشاهده شده';
  }

  @override
  String get loadingAd => 'در حال بارگذاری تبلیغ...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'تماشای ویدیوی کوتاه ($watched/$total)';
  }

  @override
  String get notNow => 'فعلاً نه';

  @override
  String get rewardWatchFullVideo =>
      'برای ثبت پیشرفت، ویدیو را تا انتها تماشا کنید و دوباره تلاش کنید.';

  @override
  String get rewardMobileOnly =>
      'تبلیغات جایزه‌دار روی دستگاه‌های iOS و Android در دسترس است.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عالی! $count ویدیوی کوتاه دیگر برای باز شدن باقی مانده.',
      one: 'عالی! فقط ۱ ویدیوی کوتاه دیگر برای باز شدن باقی مانده.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (برای باز کردن $total تبلیغ ببینید)';
  }

  @override
  String get exportButton => 'خروجی';

  @override
  String get wobblyLinesOn => 'خطوط لرزان: روشن';

  @override
  String get wobblyLinesOff => 'خطوط لرزان: خاموش';

  @override
  String get gridOn => 'شبکه: روشن';

  @override
  String get gridOff => 'شبکه: خاموش';

  @override
  String get drawTypeTitle => 'نوع رسم';

  @override
  String get lineSubtitle => 'خطوط آزاد';

  @override
  String get pixelSubtitle => 'مکعب‌های سرگرم‌کننده';

  @override
  String get backingBeatsTitle => 'ریتم پس‌زمینه';

  @override
  String get clearAll => 'پاک کردن همه';

  @override
  String get beatDrumKit => 'درامز';

  @override
  String get beatBass => 'باس';

  @override
  String get beatArpeggio => 'آرپژ';

  @override
  String get drumLayers => 'لایه‌های درام';

  @override
  String get drumKick => 'کیک';

  @override
  String get drumSnare => 'اسنیر';

  @override
  String get drumClap => 'دست‌زدن';

  @override
  String get drumHiHat => 'های‌هت';

  @override
  String get drumHiHatEighths => 'های‌هت هشتم';

  @override
  String get drumOpenHat => 'های‌هت باز';

  @override
  String get drumTom => 'تام';

  @override
  String get keyTitle => 'کلید';

  @override
  String get musicalScaleTitle => 'گام موسیقی';

  @override
  String scaleTooltip(String scale) {
    return 'گام ($scale)';
  }

  @override
  String get backgroundTitle => 'پس‌زمینه';

  @override
  String get canvasBackgroundTitle => 'پس‌زمینه بوم';

  @override
  String get noBackground => 'بدون پس‌زمینه';

  @override
  String get bgTabColor => 'رنگ';

  @override
  String get bgTabGradient => 'گرادیان';

  @override
  String get bgTabPhoto => 'عکس';

  @override
  String get gallery => 'گالری';

  @override
  String backgroundNumber(int number) {
    return 'پس‌زمینه #$number';
  }

  @override
  String get opacity => 'شفافیت';

  @override
  String get eraser => 'پاک‌کن';

  @override
  String get strokeSizeTitle => 'اندازه قلم';

  @override
  String strokeSizeTooltip(String size) {
    return 'اندازه قلم: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x بازنشانی';
  }

  @override
  String get exportSheetTitle => 'اثر خود را ذخیره کنید.';

  @override
  String get exportSheetSubtitle => 'همه‌چیز روی همین دستگاه ساخته می‌شود.';

  @override
  String get exportWavTitle => 'فایل صوتی (WAV)';

  @override
  String get exportWavSubtitle => 'یک لوپ کامل (44.1 kHz)';

  @override
  String get exportMidiTitle => 'نت‌های موسیقی (MIDI)';

  @override
  String get exportMidiSubtitle =>
      'فایل استاندارد .mid برای نرم‌افزارهای موسیقی';

  @override
  String get saveDraftTitle => 'ذخیره پیش‌نویس';

  @override
  String get saveDraftSubtitle => 'پروژه قابل ویرایش در تب پیش‌نویس‌ها';

  @override
  String get projectSaved => 'پروژه ذخیره شد';

  @override
  String exportedToLibrary(String format) {
    return '$format در کتابخانه ذخیره شد';
  }

  @override
  String get share => 'اشتراک';

  @override
  String get refreshDrawingTitle => 'پاک کردن نقاشی؟';

  @override
  String get refreshDrawingBody => 'این نقاشی پاک می‌شود و قابل بازگشت نیست.';

  @override
  String get keepIt => 'نگه دار';

  @override
  String get clear => 'پاک کن';

  @override
  String get exitProjectTitle => 'خروج از پروژه';

  @override
  String get exitProjectBody => 'پروژه شما پیش از خروج ذخیره خواهد شد.';

  @override
  String get stay => 'بمان';

  @override
  String get saveAndExit => 'ذخیره و خروج';

  @override
  String get instSoftKey => 'کیبورد نرم';

  @override
  String get instMarimba => 'ماریمبا';

  @override
  String get instWarmSynth => 'سینت گرم';

  @override
  String get instBells => 'زنگ‌ها';

  @override
  String get instPluck => 'پلاک';

  @override
  String get instFlute => 'فلوت';

  @override
  String get instStrings => 'زهی‌ها';

  @override
  String get instChime => 'چایم';

  @override
  String get instBass => 'باس';

  @override
  String get instEightBit => '۸-بیت';

  @override
  String get instSynthBass => 'سینت باس';

  @override
  String get instGuitar => 'گیتار';

  @override
  String get instSaxophone => 'ساکسیفون';

  @override
  String get brushPen => 'خودکار';

  @override
  String get brushPencil => 'مداد';

  @override
  String get brushMarker => 'ماژیک';

  @override
  String get brushSpray => 'اسپری';

  @override
  String get brushDotted => 'نقطه‌چین';

  @override
  String get brushPaintbrush => 'قلم‌مو';

  @override
  String get sizeExtraSmall => 'خیلی نازک';

  @override
  String get sizeSmall => 'نازک';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'ضخیم';

  @override
  String get sizeExtraLarge => 'خیلی ضخیم';

  @override
  String get sizeHuge => 'بسیار بزرگ';

  @override
  String get scalePentatonic => 'پنتاتونیک';

  @override
  String get scaleMajor => 'ماژور';

  @override
  String get scaleMinor => 'مینور';

  @override
  String get scaleBlues => 'بلوز';

  @override
  String get scaleChromatic => 'کروماتیک';

  @override
  String get scaleMinorPentatonic => 'پنتاتونیک مینور';

  @override
  String get scaleHarmonicMinor => 'مینور هارمونیک';

  @override
  String get scaleDorian => 'دورین';

  @override
  String get scalePhrygian => 'فریجین';

  @override
  String get scaleLydian => 'لیدین';

  @override
  String get scaleMixolydian => 'میکسولیدین';

  @override
  String get tplMushroom => 'قارچ پاپ';

  @override
  String get tplSaucer => 'بشقاب پرنده';

  @override
  String get tplSailboat => 'نسیم قایق';

  @override
  String get tplPixelArcade => 'آرکید ۸-بیت';

  @override
  String get tplSunsetWaves => 'امواج غروب';

  @override
  String get tplStarryChimes => 'زنگ‌های ستاره‌ای';

  @override
  String get tplJazzCat => 'ساکس نیمه‌شب';

  @override
  String get tplPixelHeart => 'تپش پیکسل';

  @override
  String get rateApp => 'امتیاز به برنامه';

  @override
  String get instMeow => 'میو';

  @override
  String get instKitty => 'بچه‌گربه';

  @override
  String get instPurrBass => 'باس خرخر';

  @override
  String get tplMeowCat => 'گربه میو';

  @override
  String get tplPixelKitty => 'پیشی پیکسلی';
}
