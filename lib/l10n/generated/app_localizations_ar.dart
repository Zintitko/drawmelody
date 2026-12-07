// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ارسم قطة: موسيقى وأصوات مواء';

  @override
  String get appShortName => 'موسيقى القطط';

  @override
  String get appTagline => 'ارسم قطة واسمع لحن المواء فوراً';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get onboardingTitle1 => 'ارسم لحناً';

  @override
  String get onboardingBody1 => 'حوّل كل لمسة رسم إلى صوت موسيقي.';

  @override
  String get onboardingFeatureDraw => 'ارسم بحرية';

  @override
  String get onboardingFeatureHear => 'استمع فوراً';

  @override
  String get onboardingFeatureFun => 'استمتع';

  @override
  String get onboardingTitle2 => 'أبدع بطريقتك';

  @override
  String get onboardingBody2 =>
      'جرّب الخطوط الانسيابية أو مربعات البكسل الممتعة.';

  @override
  String get onboardingFeatureSwitch => 'بدّل الأنماط';

  @override
  String get onboardingTitle3 => 'اجعله بأسلوبك';

  @override
  String get onboardingBody3 => 'اختر قالباً وألواناً وآلات موسيقية.';

  @override
  String get onboardingFeatureTemplates => 'قوالب';

  @override
  String get onboardingFeatureColors => 'ألوان';

  @override
  String get onboardingFeatureInstruments => 'آلات';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabLibrary => 'المكتبة';

  @override
  String get tabDrafts => 'المسودات';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get startCreating => 'ابدأ الإبداع';

  @override
  String get modeLine => 'خط';

  @override
  String get modePixel => 'بكسل';

  @override
  String get sectionTrend => 'رائج';

  @override
  String get sectionFunIdeas => 'أفكار ممتعة';

  @override
  String get newMelodyTitle => 'لحن جديد';

  @override
  String get newMelodySubtitle => 'اختر نمط الرسم وآلة موسيقية لأول خطوة';

  @override
  String get startDrawing => 'ابدأ الرسم';

  @override
  String bpmUnit(int bpm) {
    return '$bpm نبضة/د';
  }

  @override
  String get filterAll => 'الكل';

  @override
  String get filterAudioWav => 'صوت (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count عناصر';
  }

  @override
  String get noExportsTitle => 'لا توجد ملفات مصدّرة بعد';

  @override
  String get noExportsBody =>
      'اضغط على تصدير داخل أي رسم لحفظ صوت WAV أو نوتات MIDI.';

  @override
  String get noDraftsTitle => 'لا توجد مسودات محفوظة';

  @override
  String get noDraftsBody =>
      'ابدأ رسماً جديداً من الرئيسية واحفظه لتعديل لحنك في أي وقت.';

  @override
  String get untitledMelody => 'لحن بدون عنوان';

  @override
  String get sectionGeneral => 'عام';

  @override
  String get language => 'اللغة';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get systemDefaultLanguage => 'لغة النظام';

  @override
  String get apply => 'تطبيق';

  @override
  String get sectionSupport => 'الدعم';

  @override
  String get shareApp => 'مشاركة التطبيق';

  @override
  String get shareAppText =>
      'ارسم قطة واسمع لحن المواء مع تطبيق ارسم قطة: موسيقى وأصوات مواء!';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String appVersion(String version) {
    return 'إصدار التطبيق $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'فتح $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'شاهد $total فيديوهات قصيرة ($watched/$total مكتمل) لفتح $feature بشكل دائم.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'تمت مشاهدة $watched / $total';
  }

  @override
  String get loadingAd => 'جارٍ تحميل الإعلان...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'شاهد فيديو قصير ($watched/$total)';
  }

  @override
  String get notNow => 'ليس الآن';

  @override
  String get rewardWatchFullVideo =>
      'شاهد الفيديو بالكامل ليتم احتسابه في الفتح. حاول مجدداً عند الاستعداد.';

  @override
  String get rewardMobileOnly =>
      'إعلانات المكافآت متاحة على أجهزة iOS وAndroid.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رائع! بقي $count فيديوهات قصيرة للفتح.',
      one: 'رائع! بقي فيديو قصير واحد فقط للفتح.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (شاهد $total إعلانات للفتح)';
  }

  @override
  String get exportButton => 'تصدير';

  @override
  String get wobblyLinesOn => 'خطوط متموجة: تشغيل';

  @override
  String get wobblyLinesOff => 'خطوط متموجة: إيقاف';

  @override
  String get gridOn => 'الشبكة: تشغيل';

  @override
  String get gridOff => 'الشبكة: إيقاف';

  @override
  String get drawTypeTitle => 'نمط الرسم';

  @override
  String get lineSubtitle => 'خطوط حرة';

  @override
  String get pixelSubtitle => 'مكعبات ممتعة';

  @override
  String get backingBeatsTitle => 'الإيقاعات الخلفية';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get beatDrumKit => 'طبول';

  @override
  String get beatBass => 'باص';

  @override
  String get beatArpeggio => 'أربيجيو';

  @override
  String get drumLayers => 'طبقات الطبول';

  @override
  String get drumKick => 'كيك';

  @override
  String get drumSnare => 'سنير';

  @override
  String get drumClap => 'تصفيق';

  @override
  String get drumHiHat => 'هاي هات';

  @override
  String get drumHiHatEighths => 'هاي هات سريع';

  @override
  String get drumOpenHat => 'هاي هات مفتوح';

  @override
  String get drumTom => 'توم';

  @override
  String get keyTitle => 'المفتاح';

  @override
  String get musicalScaleTitle => 'السلم الموسيقي';

  @override
  String scaleTooltip(String scale) {
    return 'السلم ($scale)';
  }

  @override
  String get backgroundTitle => 'الخلفية';

  @override
  String get canvasBackgroundTitle => 'خلفية اللوحة';

  @override
  String get noBackground => 'بدون خلفية';

  @override
  String get bgTabColor => 'لون';

  @override
  String get bgTabGradient => 'تدرج';

  @override
  String get bgTabPhoto => 'صورة';

  @override
  String get gallery => 'المعرض';

  @override
  String backgroundNumber(int number) {
    return 'خلفية #$number';
  }

  @override
  String get opacity => 'الشفافية';

  @override
  String get eraser => 'ممحاة';

  @override
  String get strokeSizeTitle => 'حجم الفرشاة';

  @override
  String strokeSizeTooltip(String size) {
    return 'حجم الخط: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x إعادة ضبط';
  }

  @override
  String get exportSheetTitle => 'صدّر إبداعك الموسيقي.';

  @override
  String get exportSheetSubtitle => 'يتم إنشاء كل شيء على جهازك.';

  @override
  String get exportWavTitle => 'تسجيل صوتي (WAV)';

  @override
  String get exportWavSubtitle => 'حلقة كاملة بجودة عالية (44.1 kHz)';

  @override
  String get exportMidiTitle => 'نوتات موسيقية (MIDI)';

  @override
  String get exportMidiSubtitle => 'ملف .mid قياسي لبرامج الموسيقى';

  @override
  String get saveDraftTitle => 'حفظ كمسودة';

  @override
  String get saveDraftSubtitle => 'مشروع قابل للتعديل في تبويب المسودات';

  @override
  String get projectSaved => 'تم حفظ المشروع';

  @override
  String exportedToLibrary(String format) {
    return 'تم تصدير $format إلى المكتبة';
  }

  @override
  String get share => 'مشاركة';

  @override
  String get refreshDrawingTitle => 'مسح الرسم؟';

  @override
  String get refreshDrawingBody =>
      'سيتم مسح هذا الرسم ولا يمكن التراجع عن ذلك.';

  @override
  String get keepIt => 'إبقاء';

  @override
  String get clear => 'مسح';

  @override
  String get exitProjectTitle => 'الخروج من المشروع';

  @override
  String get exitProjectBody => 'سيتم حفظ مشروعك قبل مغادرة هذه الشاشة.';

  @override
  String get stay => 'البقاء';

  @override
  String get saveAndExit => 'حفظ وخروج';

  @override
  String get instSoftKey => 'بيانو ناعم';

  @override
  String get instMarimba => 'ماريمبا';

  @override
  String get instWarmSynth => 'سنث دافئ';

  @override
  String get instBells => 'أجراس';

  @override
  String get instPluck => 'وتر نقر';

  @override
  String get instFlute => 'ناي';

  @override
  String get instStrings => 'وتريات';

  @override
  String get instChime => 'رنين';

  @override
  String get instBass => 'باص';

  @override
  String get instEightBit => '8-بت';

  @override
  String get instSynthBass => 'باص إلكتروني';

  @override
  String get instGuitar => 'غيتار';

  @override
  String get instSaxophone => 'ساكسفون';

  @override
  String get brushPen => 'قلم حبر';

  @override
  String get brushPencil => 'قلم رصاص';

  @override
  String get brushMarker => 'قلم تخطيط';

  @override
  String get brushSpray => 'بخاخ';

  @override
  String get brushDotted => 'منقّط';

  @override
  String get brushPaintbrush => 'فرشاة';

  @override
  String get sizeExtraSmall => 'صغير جداً';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get sizeExtraLarge => 'كبير جداً';

  @override
  String get sizeHuge => 'ضخم';

  @override
  String get scalePentatonic => 'خماسي';

  @override
  String get scaleMajor => 'كبير';

  @override
  String get scaleMinor => 'صغير';

  @override
  String get scaleBlues => 'بلوز';

  @override
  String get scaleChromatic => 'كروماتيك';

  @override
  String get scaleMinorPentatonic => 'خماسي صغير';

  @override
  String get scaleHarmonicMinor => 'صغير توافقي';

  @override
  String get scaleDorian => 'دوريان';

  @override
  String get scalePhrygian => 'فريجيان';

  @override
  String get scaleLydian => 'ليديان';

  @override
  String get scaleMixolydian => 'ميكسوليديان';

  @override
  String get tplMushroom => 'فطر بوب';

  @override
  String get tplSaucer => 'صحن طائر';

  @override
  String get tplSailboat => 'نسيم القارب';

  @override
  String get tplPixelArcade => 'أركيد 8-بت';

  @override
  String get tplSunsetWaves => 'أمواج الغروب';

  @override
  String get tplStarryChimes => 'أجراس النجوم';

  @override
  String get tplJazzCat => 'ساكس منتصف الليل';

  @override
  String get tplPixelHeart => 'نبض البكسل';

  @override
  String get rateApp => 'تقييم التطبيق';

  @override
  String get instMeow => 'مواء';

  @override
  String get instKitty => 'قطة صغيرة';

  @override
  String get instPurrBass => 'باس الخرخرة';

  @override
  String get tplMeowCat => 'قطة المواء';

  @override
  String get tplPixelKitty => 'قطة بكسل';
}
