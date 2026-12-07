// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: म्याऊँ आवाज़';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'बिल्ली बनाएँ, म्याऊँ धुन सुनें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get next => 'अगला';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get onboardingTitle1 => 'धुन बनाएं';

  @override
  String get onboardingBody1 => 'हर रेखा को संगीत में बदलें।';

  @override
  String get onboardingFeatureDraw => 'खुलकर बनाएं';

  @override
  String get onboardingFeatureHear => 'तुरंत सुनें';

  @override
  String get onboardingFeatureFun => 'मज़ा लें';

  @override
  String get onboardingTitle2 => 'अपने अंदाज़ में रचें';

  @override
  String get onboardingBody2 => 'लहराती रेखाएं या मज़ेदार पिक्सेल आज़माएं।';

  @override
  String get onboardingFeatureSwitch => 'मोड बदलें';

  @override
  String get onboardingTitle3 => 'इसे अपना बनाएं';

  @override
  String get onboardingBody3 => 'टेम्पलेट, रंग और वाद्ययंत्र चुनें।';

  @override
  String get onboardingFeatureTemplates => 'टेम्पलेट';

  @override
  String get onboardingFeatureColors => 'रंग';

  @override
  String get onboardingFeatureInstruments => 'वाद्ययंत्र';

  @override
  String get tabHome => 'होम';

  @override
  String get tabLibrary => 'लाइब्रेरी';

  @override
  String get tabDrafts => 'ड्राफ्ट';

  @override
  String get tabSettings => 'सेटिंग्स';

  @override
  String get startCreating => 'रचना शुरू करें';

  @override
  String get modeLine => 'रेखा';

  @override
  String get modePixel => 'पिक्सेल';

  @override
  String get sectionTrend => 'ट्रेंडिंग';

  @override
  String get sectionFunIdeas => 'मज़ेदार विचार';

  @override
  String get newMelodyTitle => 'नई धुन';

  @override
  String get newMelodySubtitle =>
      'अपनी पहली रेखा के लिए मोड और वाद्ययंत्र चुनें';

  @override
  String get startDrawing => 'ड्राइंग शुरू करें';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'सभी';

  @override
  String get filterAudioWav => 'ऑडियो (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count आइटम';
  }

  @override
  String get noExportsTitle => 'अभी कोई एक्सपोर्ट नहीं';

  @override
  String get noExportsBody =>
      'WAV ऑडियो या MIDI नोट्स सेव करने के लिए किसी भी ड्राइंग में एक्सपोर्ट दबाएं।';

  @override
  String get noDraftsTitle => 'कोई ड्राफ्ट सेव नहीं है';

  @override
  String get noDraftsBody =>
      'होम से नई ड्राइंग शुरू करें और बाद में एडिट करने के लिए सेव करें।';

  @override
  String get untitledMelody => 'बिना नाम की धुन';

  @override
  String get sectionGeneral => 'सामान्य';

  @override
  String get language => 'भाषा';

  @override
  String get chooseLanguage => 'भाषा चुनें';

  @override
  String get systemDefaultLanguage => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get apply => 'लागू करें';

  @override
  String get sectionSupport => 'सहायता';

  @override
  String get shareApp => 'ऐप शेयर करें';

  @override
  String get shareAppText =>
      'Draw Cat Music के साथ बिल्ली ड्रा करें और प्यारी म्याऊँ धुन बनाएँ!';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String appVersion(String version) {
    return 'ऐप संस्करण $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature अनलॉक करें';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '$feature को हमेशा के लिए अनलॉक करने के लिए $total छोटे वीडियो देखें ($watched/$total पूरे)।';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total देखे गए';
  }

  @override
  String get loadingAd => 'विज्ञापन लोड हो रहा है...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'छोटा वीडियो देखें ($watched/$total)';
  }

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get rewardWatchFullVideo =>
      'अनलॉक गिनती के लिए पूरा वीडियो देखें। तैयार होने पर फिर कोशिश करें।';

  @override
  String get rewardMobileOnly =>
      'रिवॉर्ड विज्ञापन iOS और Android डिवाइस पर उपलब्ध हैं।';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बहुत बढ़िया! अनलॉक के लिए $count छोटे वीडियो बाकी हैं।',
      one: 'बहुत बढ़िया! अनलॉक के लिए सिर्फ़ 1 छोटा वीडियो बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (अनलॉक करने के लिए $total विज्ञापन देखें)';
  }

  @override
  String get exportButton => 'एक्सपोर्ट';

  @override
  String get wobblyLinesOn => 'लहराती रेखाएं: चालू';

  @override
  String get wobblyLinesOff => 'लहराती रेखाएं: बंद';

  @override
  String get gridOn => 'ग्रिड: चालू';

  @override
  String get gridOff => 'ग्रिड: बंद';

  @override
  String get drawTypeTitle => 'ड्राइंग प्रकार';

  @override
  String get lineSubtitle => 'फ्रीहैंड रेखाएं';

  @override
  String get pixelSubtitle => 'मज़ेदार क्यूब्स';

  @override
  String get backingBeatsTitle => 'बैकग्राउंड बीट्स';

  @override
  String get clearAll => 'सब साफ करें';

  @override
  String get beatDrumKit => 'ड्रम किट';

  @override
  String get beatBass => 'बास';

  @override
  String get beatArpeggio => 'आर्पेजियो';

  @override
  String get drumLayers => 'ड्रम लेयर';

  @override
  String get drumKick => 'किक';

  @override
  String get drumSnare => 'स्नेयर';

  @override
  String get drumClap => 'क्लैप';

  @override
  String get drumHiHat => 'हाई-हैट';

  @override
  String get drumHiHatEighths => 'हाई-हैट 8ths';

  @override
  String get drumOpenHat => 'ओपन हैट';

  @override
  String get drumTom => 'टॉम';

  @override
  String get keyTitle => 'स्वर (की)';

  @override
  String get musicalScaleTitle => 'संगीत स्केल';

  @override
  String scaleTooltip(String scale) {
    return 'स्केल ($scale)';
  }

  @override
  String get backgroundTitle => 'बैकग्राउंड';

  @override
  String get canvasBackgroundTitle => 'कैनवास बैकग्राउंड';

  @override
  String get noBackground => 'कोई बैकग्राउंड नहीं';

  @override
  String get bgTabColor => 'रंग';

  @override
  String get bgTabGradient => 'ग्रेडिएंट';

  @override
  String get bgTabPhoto => 'फ़ोटो';

  @override
  String get gallery => 'गैलरी';

  @override
  String backgroundNumber(int number) {
    return 'बैकग्राउंड #$number';
  }

  @override
  String get opacity => 'पारदर्शिता';

  @override
  String get eraser => 'इरेज़र';

  @override
  String get strokeSizeTitle => 'ब्रश आकार';

  @override
  String strokeSizeTooltip(String size) {
    return 'आकार: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x रीसेट';
  }

  @override
  String get exportSheetTitle => 'अपनी रचना एक्सपोर्ट करें।';

  @override
  String get exportSheetSubtitle => 'सब कुछ इसी डिवाइस पर बनाया जाता है।';

  @override
  String get exportWavTitle => 'ऑडियो रिकॉर्डिंग (WAV)';

  @override
  String get exportWavSubtitle => 'एक पूरा लूप (44.1 kHz)';

  @override
  String get exportMidiTitle => 'संगीत नोट्स (MIDI)';

  @override
  String get exportMidiSubtitle => 'DAW के लिए मानक .mid फ़ाइल';

  @override
  String get saveDraftTitle => 'ड्राफ्ट सेव करें';

  @override
  String get saveDraftSubtitle => 'ड्राफ्ट टैब में दोबारा एडिट करें';

  @override
  String get projectSaved => 'प्रोजेक्ट सेव हो गया';

  @override
  String exportedToLibrary(String format) {
    return '$format लाइब्रेरी में एक्सपोर्ट हुआ';
  }

  @override
  String get share => 'शेयर करें';

  @override
  String get refreshDrawingTitle => 'ड्राइंग साफ करें?';

  @override
  String get refreshDrawingBody =>
      'यह ड्राइंग मिट जाएगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String get keepIt => 'रखें';

  @override
  String get clear => 'साफ करें';

  @override
  String get exitProjectTitle => 'प्रोजेक्ट से बाहर निकलें';

  @override
  String get exitProjectBody =>
      'बाहर जाने से पहले आपका प्रोजेक्ट सेव हो जाएगा।';

  @override
  String get stay => 'रुकें';

  @override
  String get saveAndExit => 'सेव और बाहर जाएं';

  @override
  String get instSoftKey => 'सॉफ्ट की';

  @override
  String get instMarimba => 'मरिंबा';

  @override
  String get instWarmSynth => 'वार्म सिंथ';

  @override
  String get instBells => 'घंटियाँ';

  @override
  String get instPluck => 'प्लक';

  @override
  String get instFlute => 'बांसुरी';

  @override
  String get instStrings => 'स्ट्रिंग्स';

  @override
  String get instChime => 'चाइम';

  @override
  String get instBass => 'बास';

  @override
  String get instEightBit => '8-बिट';

  @override
  String get instSynthBass => 'सिंथ बास';

  @override
  String get instGuitar => 'गिटार';

  @override
  String get instSaxophone => 'सैक्सोफोन';

  @override
  String get brushPen => 'पेन';

  @override
  String get brushPencil => 'पेंसिल';

  @override
  String get brushMarker => 'मार्कर';

  @override
  String get brushSpray => 'स्प्रे';

  @override
  String get brushDotted => 'बिंदुदार';

  @override
  String get brushPaintbrush => 'पेंटब्रश';

  @override
  String get sizeExtraSmall => 'बहुत पतला';

  @override
  String get sizeSmall => 'पतला';

  @override
  String get sizeMedium => 'मध्यम';

  @override
  String get sizeLarge => 'मोटा';

  @override
  String get sizeExtraLarge => 'बहुत मोटा';

  @override
  String get sizeHuge => 'विशाल';

  @override
  String get scalePentatonic => 'पेंटाटोनिक';

  @override
  String get scaleMajor => 'मेजर';

  @override
  String get scaleMinor => 'माइनर';

  @override
  String get scaleBlues => 'ब्लूज़';

  @override
  String get scaleChromatic => 'क्रोमैटिक';

  @override
  String get scaleMinorPentatonic => 'माइनर पेंटाटोनिक';

  @override
  String get scaleHarmonicMinor => 'हार्मोनिक माइनर';

  @override
  String get scaleDorian => 'डोरियन';

  @override
  String get scalePhrygian => 'फ्रिजियन';

  @override
  String get scaleLydian => 'लिडियन';

  @override
  String get scaleMixolydian => 'मिक्सोलिडियन';

  @override
  String get tplMushroom => 'मशरूम पॉप';

  @override
  String get tplSaucer => 'उड़न तश्तरी';

  @override
  String get tplSailboat => 'नाव की हवा';

  @override
  String get tplPixelArcade => '8-बिट आर्केड';

  @override
  String get tplSunsetWaves => 'सूर्यास्त की लहरें';

  @override
  String get tplStarryChimes => 'तारों की घंटी';

  @override
  String get tplJazzCat => 'मिडनाइट सैक्स';

  @override
  String get tplPixelHeart => 'पिक्सेल धड़कन';

  @override
  String get rateApp => 'ऐप को रेट करें';

  @override
  String get instMeow => 'म्याऊँ';

  @override
  String get instKitty => 'किटी';

  @override
  String get instPurrBass => 'पर्र बास';

  @override
  String get tplMeowCat => 'म्याऊँ बिल्ली';

  @override
  String get tplPixelKitty => 'पिक्सेल किटी';
}
