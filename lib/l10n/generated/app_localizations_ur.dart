// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: میاؤں آوازیں';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'بلی بنائیں اور میاؤں دھن سنیں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String get next => 'اگلا';

  @override
  String get getStarted => 'شروع کریں';

  @override
  String get onboardingTitle1 => 'ایک دُھن بنائیں';

  @override
  String get onboardingBody1 => 'ہر لکیر کو موسیقی میں بدلیں۔';

  @override
  String get onboardingFeatureDraw => 'آزادی سے بنائیں';

  @override
  String get onboardingFeatureHear => 'فوراً سنیں';

  @override
  String get onboardingFeatureFun => 'مزہ لیں';

  @override
  String get onboardingTitle2 => 'اپنے انداز میں بنائیں';

  @override
  String get onboardingBody2 => 'رواں لکیریں یا دلچسپ پکسلز آزمائیں۔';

  @override
  String get onboardingFeatureSwitch => 'موڈ بدلیں';

  @override
  String get onboardingTitle3 => 'اپنا انداز دیں';

  @override
  String get onboardingBody3 => 'ٹیمپلیٹ، رنگ اور ساز منتخب کریں۔';

  @override
  String get onboardingFeatureTemplates => 'ٹیمپلیٹس';

  @override
  String get onboardingFeatureColors => 'رنگ';

  @override
  String get onboardingFeatureInstruments => 'ساز';

  @override
  String get tabHome => 'ہوم';

  @override
  String get tabLibrary => 'لائبریری';

  @override
  String get tabDrafts => 'مسودے';

  @override
  String get tabSettings => 'ترتیبات';

  @override
  String get startCreating => 'تخلیق شروع کریں';

  @override
  String get modeLine => 'لکیر';

  @override
  String get modePixel => 'پکسل';

  @override
  String get sectionTrend => 'مقبول';

  @override
  String get sectionFunIdeas => 'دلچسپ خیالات';

  @override
  String get newMelodyTitle => 'نئی دُھن';

  @override
  String get newMelodySubtitle => 'پہلی لکیر کے لیے موڈ اور ساز منتخب کریں';

  @override
  String get startDrawing => 'ڈرائنگ شروع کریں';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'سب';

  @override
  String get filterAudioWav => 'آڈیو (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count آئٹمز';
  }

  @override
  String get noExportsTitle => 'ابھی کوئی ایکسپورٹ نہیں';

  @override
  String get noExportsBody =>
      'WAV آڈیو یا MIDI نوٹس محفوظ کرنے کے لیے ایکسپورٹ دبائیں۔';

  @override
  String get noDraftsTitle => 'کوئی مسودہ محفوظ نہیں';

  @override
  String get noDraftsBody =>
      'ہوم سے نئی ڈرائنگ شروع کریں اور بعد میں ترمیم کے لیے محفوظ کریں۔';

  @override
  String get untitledMelody => 'بے نام دُھن';

  @override
  String get sectionGeneral => 'عمومی';

  @override
  String get language => 'زبان';

  @override
  String get chooseLanguage => 'زبان منتخب کریں';

  @override
  String get systemDefaultLanguage => 'سسٹم ڈیفالٹ';

  @override
  String get apply => 'لاگو کریں';

  @override
  String get sectionSupport => 'مدد';

  @override
  String get shareApp => 'ایپ شیئر کریں';

  @override
  String get shareAppText =>
      'Draw Cat Music کے ساتھ بلی ڈرا کریں اور میاؤں موسیقی بنائیں!';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String appVersion(String version) {
    return 'ایپ ورژن $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature ان لاک کریں';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '$feature ہمیشہ کے لیے ان لاک کرنے کے لیے $total مختصر ویڈیوز دیکھیں ($watched/$total مکمل)۔';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total دیکھی گئیں';
  }

  @override
  String get loadingAd => 'اشتہار لوڈ ہو رہا ہے...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'مختصر ویڈیو دیکھیں ($watched/$total)';
  }

  @override
  String get notNow => 'ابھی نہیں';

  @override
  String get rewardWatchFullVideo =>
      'ان لاک شمار ہونے کے لیے پوری ویڈیو دیکھیں۔ تیار ہونے پر دوبارہ کوشش کریں۔';

  @override
  String get rewardMobileOnly =>
      'انعام والے اشتہارات iOS اور Android پر دستیاب ہیں۔';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'زبردست! ان لاک کے لیے $count مختصر ویڈیوز باقی ہیں۔',
      one: 'زبردست! ان لاک کے لیے صرف 1 مختصر ویڈیو باقی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (ان لاک کے لیے $total اشتہارات دیکھیں)';
  }

  @override
  String get exportButton => 'ایکسپورٹ';

  @override
  String get wobblyLinesOn => 'متحرک لکیریں: آن';

  @override
  String get wobblyLinesOff => 'متحرک لکیریں: آف';

  @override
  String get gridOn => 'گرڈ: آن';

  @override
  String get gridOff => 'گرڈ: آف';

  @override
  String get drawTypeTitle => 'ڈرائنگ کی قسم';

  @override
  String get lineSubtitle => 'آزاد لکیریں';

  @override
  String get pixelSubtitle => 'پکسل بلاکس';

  @override
  String get backingBeatsTitle => 'بیکنگ بیٹس';

  @override
  String get clearAll => 'سب صاف کریں';

  @override
  String get beatDrumKit => 'ڈرم کٹ';

  @override
  String get beatBass => 'باس';

  @override
  String get beatArpeggio => 'آرپیجیو';

  @override
  String get drumLayers => 'ڈرم لیئرز';

  @override
  String get drumKick => 'کک';

  @override
  String get drumSnare => 'اسنیئر';

  @override
  String get drumClap => 'کلیپ';

  @override
  String get drumHiHat => 'ہائی ہیٹ';

  @override
  String get drumHiHatEighths => 'ہائی ہیٹ 8ths';

  @override
  String get drumOpenHat => 'اوپن ہیٹ';

  @override
  String get drumTom => 'ٹام';

  @override
  String get keyTitle => 'کی';

  @override
  String get musicalScaleTitle => 'میوزیکل اسکیل';

  @override
  String scaleTooltip(String scale) {
    return 'اسکیل ($scale)';
  }

  @override
  String get backgroundTitle => 'بیک گراؤنڈ';

  @override
  String get canvasBackgroundTitle => 'کینوس بیک گراؤنڈ';

  @override
  String get noBackground => 'کوئی بیک گراؤنڈ نہیں';

  @override
  String get bgTabColor => 'رنگ';

  @override
  String get bgTabGradient => 'گریڈینٹ';

  @override
  String get bgTabPhoto => 'تصویر';

  @override
  String get gallery => 'گیلری';

  @override
  String backgroundNumber(int number) {
    return 'بیک گراؤنڈ #$number';
  }

  @override
  String get opacity => 'شفافیت';

  @override
  String get eraser => 'ربڑ';

  @override
  String get strokeSizeTitle => 'لکیر کا سائز';

  @override
  String strokeSizeTooltip(String size) {
    return 'سائز: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x ری سیٹ';
  }

  @override
  String get exportSheetTitle => 'اپنی تخلیق ایکسپورٹ کریں۔';

  @override
  String get exportSheetSubtitle => 'سب کچھ آپ کے آلے پر تیار ہوتا ہے۔';

  @override
  String get exportWavTitle => 'آڈیو ریکارڈنگ (WAV)';

  @override
  String get exportWavSubtitle => 'مکمل لوپ (44.1 kHz)';

  @override
  String get exportMidiTitle => 'میوزک نوٹس (MIDI)';

  @override
  String get exportMidiSubtitle => 'معیاری .mid فائل';

  @override
  String get saveDraftTitle => 'مسودہ محفوظ کریں';

  @override
  String get saveDraftSubtitle => 'مسودے ٹیب میں دوبارہ قابلِ ترمیم';

  @override
  String get projectSaved => 'پروجیکٹ محفوظ ہو گیا';

  @override
  String exportedToLibrary(String format) {
    return '$format لائبریری میں محفوظ ہو گیا';
  }

  @override
  String get share => 'شیئر کریں';

  @override
  String get refreshDrawingTitle => 'ڈرائنگ صاف کریں؟';

  @override
  String get refreshDrawingBody =>
      'یہ ڈرائنگ مٹ جائے گی۔ اسے واپس نہیں لایا جا سکتا۔';

  @override
  String get keepIt => 'رکھیں';

  @override
  String get clear => 'صاف کریں';

  @override
  String get exitProjectTitle => 'پروجیکٹ سے باہر نکلیں';

  @override
  String get exitProjectBody =>
      'باہر نکلنے سے پہلے آپ کا پروجیکٹ محفوظ کر لیا جائے گا۔';

  @override
  String get stay => 'رکیں';

  @override
  String get saveAndExit => 'محفوظ کریں اور نکلیں';

  @override
  String get instSoftKey => 'سافٹ کی';

  @override
  String get instMarimba => 'مارمبا';

  @override
  String get instWarmSynth => 'وارم سنتھ';

  @override
  String get instBells => 'گھنٹیاں';

  @override
  String get instPluck => 'پلک';

  @override
  String get instFlute => 'بانسری';

  @override
  String get instStrings => 'اسٹرنگز';

  @override
  String get instChime => 'چائم';

  @override
  String get instBass => 'باس';

  @override
  String get instEightBit => '8-بٹ';

  @override
  String get instSynthBass => 'سنتھ باس';

  @override
  String get instGuitar => 'گٹار';

  @override
  String get instSaxophone => 'سیکسوفون';

  @override
  String get brushPen => 'قلم';

  @override
  String get brushPencil => 'پنسل';

  @override
  String get brushMarker => 'مارکر';

  @override
  String get brushSpray => 'اسپرے';

  @override
  String get brushDotted => 'نقطے دار';

  @override
  String get brushPaintbrush => 'پینٹ برش';

  @override
  String get sizeExtraSmall => 'بہت باریک';

  @override
  String get sizeSmall => 'باریک';

  @override
  String get sizeMedium => 'درمیانہ';

  @override
  String get sizeLarge => 'موٹا';

  @override
  String get sizeExtraLarge => 'بہت موٹا';

  @override
  String get sizeHuge => 'بہت بڑا';

  @override
  String get scalePentatonic => 'پینٹاٹونک';

  @override
  String get scaleMajor => 'میجر';

  @override
  String get scaleMinor => 'مائنر';

  @override
  String get scaleBlues => 'بلوز';

  @override
  String get scaleChromatic => 'کرومیٹک';

  @override
  String get scaleMinorPentatonic => 'مائنر پینٹاٹونک';

  @override
  String get scaleHarmonicMinor => 'ہارمونک مائنر';

  @override
  String get scaleDorian => 'ڈورین';

  @override
  String get scalePhrygian => 'فریجین';

  @override
  String get scaleLydian => 'لیڈین';

  @override
  String get scaleMixolydian => 'مکسولیڈین';

  @override
  String get tplMushroom => 'مشروم پاپ';

  @override
  String get tplSaucer => 'اڑن طشتری';

  @override
  String get tplSailboat => 'بادبانی ہوا';

  @override
  String get tplPixelArcade => '8-بٹ آرکیڈ';

  @override
  String get tplSunsetWaves => 'غروب کی لہریں';

  @override
  String get tplStarryChimes => 'ستاروں کی گھنٹیاں';

  @override
  String get tplJazzCat => 'آدھی رات کا سیکس';

  @override
  String get tplPixelHeart => 'پکسل دھڑکن';

  @override
  String get rateApp => 'ایپ کی درجہ بندی کریں';

  @override
  String get instMeow => 'میاؤں';

  @override
  String get instKitty => 'ننھی بلی';

  @override
  String get instPurrBass => 'پر باس';

  @override
  String get tplMeowCat => 'میاؤں بلی';

  @override
  String get tplPixelKitty => 'پکسل بلی';
}
