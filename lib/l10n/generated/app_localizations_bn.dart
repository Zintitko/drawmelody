// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: মিউ সুর';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'বিড়াল আঁকুন, মিউ সুর শুনুন';

  @override
  String get skip => 'এড়িয়ে যান';

  @override
  String get next => 'পরবর্তী';

  @override
  String get getStarted => 'শুরু করুন';

  @override
  String get onboardingTitle1 => 'একটি সুর আঁকুন';

  @override
  String get onboardingBody1 => 'প্রতিটি টানকে সুরে রূপান্তর করুন।';

  @override
  String get onboardingFeatureDraw => 'মুক্তভাবে আঁকুন';

  @override
  String get onboardingFeatureHear => 'সাথে সাথে শুনুন';

  @override
  String get onboardingFeatureFun => 'আনন্দ নিন';

  @override
  String get onboardingTitle2 => 'নিজের মতো তৈরি করুন';

  @override
  String get onboardingBody2 => 'মসৃণ রেখা বা মজাদার পিক্সেল ব্যবহার করুন।';

  @override
  String get onboardingFeatureSwitch => 'মোড বদলান';

  @override
  String get onboardingTitle3 => 'নিজের ছোঁয়া দিন';

  @override
  String get onboardingBody3 => 'টেমপ্লেট, রঙ এবং বাদ্যযন্ত্র বেছে নিন।';

  @override
  String get onboardingFeatureTemplates => 'টেমপ্লেট';

  @override
  String get onboardingFeatureColors => 'রঙ';

  @override
  String get onboardingFeatureInstruments => 'বাদ্যযন্ত্র';

  @override
  String get tabHome => 'হোম';

  @override
  String get tabLibrary => 'লাইব্রেরি';

  @override
  String get tabDrafts => 'খসড়া';

  @override
  String get tabSettings => 'সেটিংস';

  @override
  String get startCreating => 'তৈরি শুরু করুন';

  @override
  String get modeLine => 'রেখা';

  @override
  String get modePixel => 'পিক্সেল';

  @override
  String get sectionTrend => 'জনপ্রিয়';

  @override
  String get sectionFunIdeas => 'মজাদার আইডিয়া';

  @override
  String get newMelodyTitle => 'নতুন সুর';

  @override
  String get newMelodySubtitle => 'প্রথম রেখার জন্য মোড ও বাদ্যযন্ত্র বেছে নিন';

  @override
  String get startDrawing => 'আঁকা শুরু করুন';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'সব';

  @override
  String get filterAudioWav => 'অডিও (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$countটি আইটেম';
  }

  @override
  String get noExportsTitle => 'এখনও কোনো এক্সপোর্ট নেই';

  @override
  String get noExportsBody =>
      'WAV অডিও বা MIDI নোট সেভ করতে যেকোনো আঁকায় এক্সপোর্ট চাপুন।';

  @override
  String get noDraftsTitle => 'কোনো খসড়া সেভ করা নেই';

  @override
  String get noDraftsBody =>
      'হোম থেকে নতুন আঁকা শুরু করুন এবং পরে এডিটের জন্য সেভ করুন।';

  @override
  String get untitledMelody => 'নামহীন সুর';

  @override
  String get sectionGeneral => 'সাধারণ';

  @override
  String get language => 'ভাষা';

  @override
  String get chooseLanguage => 'ভাষা বেছে নিন';

  @override
  String get systemDefaultLanguage => 'সিস্টেম ডিফল্ট';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get sectionSupport => 'সহায়তা';

  @override
  String get shareApp => 'অ্যাপ শেয়ার করুন';

  @override
  String get shareAppText =>
      'Draw Cat Music দিয়ে বিড়াল আঁকুন এবং মজার মিউ মিউজিক তৈরি করুন!';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String appVersion(String version) {
    return 'অ্যাপ সংস্করণ $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature আনলক করুন';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '$feature স্থায়ীভাবে আনলক করতে $totalটি ছোট ভিডিও দেখুন ($watched/$total সম্পন্ন)।';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total দেখা হয়েছে';
  }

  @override
  String get loadingAd => 'বিজ্ঞাপন লোড হচ্ছে...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'ছোট ভিডিও দেখুন ($watched/$total)';
  }

  @override
  String get notNow => 'এখন নয়';

  @override
  String get rewardWatchFullVideo =>
      'আনলক গণনার জন্য পুরো ভিডিও দেখুন। প্রস্তুত হলে আবার চেষ্টা করুন।';

  @override
  String get rewardMobileOnly =>
      'রিওয়ার্ডেড বিজ্ঞাপন iOS ও Android ডিভাইসে উপলব্ধ।';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দারুণ! আনলক করতে আর $countটি ছোট ভিডিও বাকি।',
      one: 'দারুণ! আনলক করতে আর মাত্র ১টি ছোট ভিডিও বাকি।',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (আনলক করতে $totalটি বিজ্ঞাপন দেখুন)';
  }

  @override
  String get exportButton => 'এক্সপোর্ট';

  @override
  String get wobblyLinesOn => 'দোলানো রেখা: চালু';

  @override
  String get wobblyLinesOff => 'দোলানো রেখা: বন্ধ';

  @override
  String get gridOn => 'গ্রিড: চালু';

  @override
  String get gridOff => 'গ্রিড: বন্ধ';

  @override
  String get drawTypeTitle => 'আঁকার ধরন';

  @override
  String get lineSubtitle => 'মুক্ত রেখা';

  @override
  String get pixelSubtitle => 'মজাদার কিউব';

  @override
  String get backingBeatsTitle => 'ব্যাকিং বিটস';

  @override
  String get clearAll => 'সব মুছুন';

  @override
  String get beatDrumKit => 'ড্রাম কিট';

  @override
  String get beatBass => 'বেস';

  @override
  String get beatArpeggio => 'আর্পেজিও';

  @override
  String get drumLayers => 'ড্রাম লেয়ার';

  @override
  String get drumKick => 'কিক';

  @override
  String get drumSnare => 'স্নেয়ার';

  @override
  String get drumClap => 'তালি';

  @override
  String get drumHiHat => 'হাই-হ্যাট';

  @override
  String get drumHiHatEighths => 'হাই-হ্যাট 8ths';

  @override
  String get drumOpenHat => 'ওপেন হ্যাট';

  @override
  String get drumTom => 'টম';

  @override
  String get keyTitle => 'সুর (কী)';

  @override
  String get musicalScaleTitle => 'সুরের স্কেল';

  @override
  String scaleTooltip(String scale) {
    return 'স্কেল ($scale)';
  }

  @override
  String get backgroundTitle => 'ব্যাকগ্রাউন্ড';

  @override
  String get canvasBackgroundTitle => 'ক্যানভাস ব্যাকগ্রাউন্ড';

  @override
  String get noBackground => 'ব্যাকগ্রাউন্ড নেই';

  @override
  String get bgTabColor => 'রঙ';

  @override
  String get bgTabGradient => 'গ্রেডিয়েন্ট';

  @override
  String get bgTabPhoto => 'ছবি';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String backgroundNumber(int number) {
    return 'ব্যাকগ্রাউন্ড #$number';
  }

  @override
  String get opacity => 'স্বচ্ছতা';

  @override
  String get eraser => 'রাবার';

  @override
  String get strokeSizeTitle => 'রেখার আকার';

  @override
  String strokeSizeTooltip(String size) {
    return 'রেখার আকার: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x রিসেট';
  }

  @override
  String get exportSheetTitle => 'আপনার সৃষ্টি এক্সপোর্ট করুন।';

  @override
  String get exportSheetSubtitle => 'সবকিছু আপনার ডিভাইসেই তৈরি হয়।';

  @override
  String get exportWavTitle => 'অডিও রেকর্ডিং (WAV)';

  @override
  String get exportWavSubtitle => 'একটি সম্পূর্ণ লুপ (44.1 kHz)';

  @override
  String get exportMidiTitle => 'মিউজিক নোট (MIDI)';

  @override
  String get exportMidiSubtitle => 'DAW-এর জন্য স্ট্যান্ডার্ড .mid ফাইল';

  @override
  String get saveDraftTitle => 'খসড়া সেভ করুন';

  @override
  String get saveDraftSubtitle => 'খসড়া ট্যাবে পুনরায় এডিটযোগ্য প্রজেক্ট';

  @override
  String get projectSaved => 'প্রজেক্ট সেভ হয়েছে';

  @override
  String exportedToLibrary(String format) {
    return '$format লাইব্রেরিতে এক্সপোর্ট হয়েছে';
  }

  @override
  String get share => 'শেয়ার';

  @override
  String get refreshDrawingTitle => 'আঁকা মুছে ফেলবেন?';

  @override
  String get refreshDrawingBody =>
      'এই আঁকাটি মুছে যাবে। এটি আর ফিরিয়ে আনা যাবে না।';

  @override
  String get keepIt => 'রাখুন';

  @override
  String get clear => 'মুছুন';

  @override
  String get exitProjectTitle => 'প্রজেক্ট থেকে বের হন';

  @override
  String get exitProjectBody => 'বের হওয়ার আগে আপনার প্রজেক্ট সেভ করা হবে।';

  @override
  String get stay => 'থাকুন';

  @override
  String get saveAndExit => 'সেভ ও প্রস্থান';

  @override
  String get instSoftKey => 'সফট কী';

  @override
  String get instMarimba => 'মারিম্বা';

  @override
  String get instWarmSynth => 'ওয়ার্ম সিন্থ';

  @override
  String get instBells => 'ঘণ্টা';

  @override
  String get instPluck => 'প্লাক';

  @override
  String get instFlute => 'বাঁশি';

  @override
  String get instStrings => 'স্ট্রিংস';

  @override
  String get instChime => 'চাইম';

  @override
  String get instBass => 'বেস';

  @override
  String get instEightBit => '8-বিট';

  @override
  String get instSynthBass => 'সিন্থ বেস';

  @override
  String get instGuitar => 'গিটার';

  @override
  String get instSaxophone => 'স্যাক্সোফোন';

  @override
  String get brushPen => 'কলম';

  @override
  String get brushPencil => 'পেন্সিল';

  @override
  String get brushMarker => 'মার্কার';

  @override
  String get brushSpray => 'স্প্রে';

  @override
  String get brushDotted => 'বিন্দুযুক্ত';

  @override
  String get brushPaintbrush => 'তুলি';

  @override
  String get sizeExtraSmall => 'খুব সরু';

  @override
  String get sizeSmall => 'সরু';

  @override
  String get sizeMedium => 'মাঝারি';

  @override
  String get sizeLarge => 'মোটা';

  @override
  String get sizeExtraLarge => 'খুব মোটা';

  @override
  String get sizeHuge => 'বিশাল';

  @override
  String get scalePentatonic => 'পেন্টাটোনিক';

  @override
  String get scaleMajor => 'মেজর';

  @override
  String get scaleMinor => 'মাইনর';

  @override
  String get scaleBlues => 'ব্লুজ';

  @override
  String get scaleChromatic => 'ক্রোম্যাটিক';

  @override
  String get scaleMinorPentatonic => 'মাইনর পেন্টাটোনিক';

  @override
  String get scaleHarmonicMinor => 'হারমোনিক মাইনর';

  @override
  String get scaleDorian => 'ডোরিয়ান';

  @override
  String get scalePhrygian => 'ফ্রিজিয়ান';

  @override
  String get scaleLydian => 'লিডিয়ান';

  @override
  String get scaleMixolydian => 'মিক্সোলিডিয়ান';

  @override
  String get tplMushroom => 'মাশরুম পপ';

  @override
  String get tplSaucer => 'ফ্লাইং সসার';

  @override
  String get tplSailboat => 'পালতোলা হাওয়া';

  @override
  String get tplPixelArcade => '8-বিট আর্কেড';

  @override
  String get tplSunsetWaves => 'সূর্যাস্তের ঢেউ';

  @override
  String get tplStarryChimes => 'তারার ঘণ্টা';

  @override
  String get tplJazzCat => 'মধ্যরাতের স্যাক্স';

  @override
  String get tplPixelHeart => 'পিক্সেল হৃদস্পন্দন';

  @override
  String get rateApp => 'অ্যাপ রেট করুন';

  @override
  String get instMeow => 'মিউ';

  @override
  String get instKitty => 'ছানা বিড়াল';

  @override
  String get instPurrBass => 'পার বেস';

  @override
  String get tplMeowCat => 'মিউ বিড়াল';

  @override
  String get tplPixelKitty => 'পিক্সেল কিটি';
}
