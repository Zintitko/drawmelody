// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Tunog ng Pusa';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Gumuhit ng pusa, marinig ang meow';

  @override
  String get skip => 'Laktawan';

  @override
  String get next => 'Susunod';

  @override
  String get getStarted => 'Magsimula';

  @override
  String get onboardingTitle1 => 'Gumuhit ng melodiya';

  @override
  String get onboardingBody1 => 'Gawing musika ang bawat guhit.';

  @override
  String get onboardingFeatureDraw => 'Malayang guhit';

  @override
  String get onboardingFeatureHear => 'Pakinggan';

  @override
  String get onboardingFeatureFun => 'Magsaya';

  @override
  String get onboardingTitle2 => 'Lumikha sa sarili mong paraan';

  @override
  String get onboardingBody2 =>
      'Subukan ang linyang dumadaloy o makulay na pixel.';

  @override
  String get onboardingFeatureSwitch => 'Palit ng mode';

  @override
  String get onboardingTitle3 => 'Gawing iyo ito';

  @override
  String get onboardingBody3 => 'Pumili ng template, kulay, at instrumento.';

  @override
  String get onboardingFeatureTemplates => 'Mga Template';

  @override
  String get onboardingFeatureColors => 'Mga Kulay';

  @override
  String get onboardingFeatureInstruments => 'Mga Instrumento';

  @override
  String get tabHome => 'Home';

  @override
  String get tabLibrary => 'Aklatan';

  @override
  String get tabDrafts => 'Mga Draft';

  @override
  String get tabSettings => 'Settings';

  @override
  String get startCreating => 'Magsimulang Lumikha';

  @override
  String get modeLine => 'Linya';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Trending';

  @override
  String get sectionFunIdeas => 'Masasayang Ideya';

  @override
  String get newMelodyTitle => 'Bagong melodiya';

  @override
  String get newMelodySubtitle =>
      'Pumili ng mode at instrumento para sa unang guhit mo';

  @override
  String get startDrawing => 'Simulan ang pagguhit';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Lahat';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count item';
  }

  @override
  String get noExportsTitle => 'Wala pang na-export';

  @override
  String get noExportsBody =>
      'Pindutin ang Export sa anumang guhit para mag-save ng WAV audio o MIDI notes.';

  @override
  String get noDraftsTitle => 'Wala pang naka-save na draft';

  @override
  String get noDraftsBody =>
      'Magsimula ng bagong guhit sa Home at i-save para maituloy anumang oras.';

  @override
  String get untitledMelody => 'Walang Pamagat na Melodiya';

  @override
  String get sectionGeneral => 'Pangkalahatan';

  @override
  String get language => 'Wika';

  @override
  String get chooseLanguage => 'Pumili ng wika';

  @override
  String get systemDefaultLanguage => 'Default ng System';

  @override
  String get apply => 'Ilapat';

  @override
  String get sectionSupport => 'Suporta';

  @override
  String get shareApp => 'Ibahagi ang app';

  @override
  String get shareAppText =>
      'Gumuhit ng pusa at gumawa ng meow music gamit ang Draw Cat Music!';

  @override
  String get privacyPolicy => 'Patakaran sa Privacy';

  @override
  String appVersion(String version) {
    return 'BERSYON NG APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'I-unlock ang $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Manood ng $total maikling video ($watched/$total tapos na) upang permanenteng ma-unlock ang $feature.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total napanood';
  }

  @override
  String get loadingAd => 'Nilo-load ang Ad...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Manood ng Maikling Video ($watched/$total)';
  }

  @override
  String get notNow => 'Hindi muna';

  @override
  String get rewardWatchFullVideo =>
      'Panoorin ang buong video upang mabilang sa pag-unlock. Subukan ulit kapag handa ka na.';

  @override
  String get rewardMobileOnly =>
      'Available ang mga rewarded ad sa iOS at Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Galing! $count maikling video pa para ma-unlock.',
      one: 'Galing! 1 maikling video na lang para ma-unlock.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Manood ng $total ads para ma-unlock)';
  }

  @override
  String get exportButton => 'Export';

  @override
  String get wobblyLinesOn => 'Gumagalaw na linya: bukas';

  @override
  String get wobblyLinesOff => 'Gumagalaw na linya: sarado';

  @override
  String get gridOn => 'Grid: bukas';

  @override
  String get gridOff => 'Grid: sarado';

  @override
  String get drawTypeTitle => 'Uri ng Guhit';

  @override
  String get lineSubtitle => 'Malayang linya';

  @override
  String get pixelSubtitle => 'Masasayang pixel';

  @override
  String get backingBeatsTitle => 'Mga Backing Beat';

  @override
  String get clearAll => 'Burahin lahat';

  @override
  String get beatDrumKit => 'Drum kit';

  @override
  String get beatBass => 'Bass';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Mga Layer ng Drum';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat 8ths';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tono';

  @override
  String get musicalScaleTitle => 'Iskala ng Musika';

  @override
  String scaleTooltip(String scale) {
    return 'Iskala ($scale)';
  }

  @override
  String get backgroundTitle => 'Background';

  @override
  String get canvasBackgroundTitle => 'Background ng Canvas';

  @override
  String get noBackground => 'Walang background';

  @override
  String get bgTabColor => 'Kulay';

  @override
  String get bgTabGradient => 'Gradient';

  @override
  String get bgTabPhoto => 'Larawan';

  @override
  String get gallery => 'Gallery';

  @override
  String backgroundNumber(int number) {
    return 'Background #$number';
  }

  @override
  String get opacity => 'Linaw';

  @override
  String get eraser => 'Pambura';

  @override
  String get strokeSizeTitle => 'Laki ng Guhit';

  @override
  String strokeSizeTooltip(String size) {
    return 'Laki ng guhit: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x I-reset';
  }

  @override
  String get exportSheetTitle => 'I-export ang iyong likha.';

  @override
  String get exportSheetSubtitle => 'Lahat ay ginagawa sa iyong device.';

  @override
  String get exportWavTitle => 'Audio recording (WAV)';

  @override
  String get exportWavSubtitle => 'Isang loop + release tail (44.1 kHz)';

  @override
  String get exportMidiTitle => 'Mga nota (MIDI)';

  @override
  String get exportMidiSubtitle => 'Karaniwang .mid file para sa DAW';

  @override
  String get saveDraftTitle => 'I-save ang Draft';

  @override
  String get saveDraftSubtitle => 'Maaring i-edit ulit sa tab ng Mga Draft';

  @override
  String get projectSaved => 'Nai-save ang proyekto';

  @override
  String exportedToLibrary(String format) {
    return 'Na-export ang $format sa Aklatan';
  }

  @override
  String get share => 'Ibahagi';

  @override
  String get refreshDrawingTitle => 'Burahin ang Guhit?';

  @override
  String get refreshDrawingBody =>
      'BUBURAHIN nito ang guhit. Hindi na ito maibabalik.';

  @override
  String get keepIt => 'Panatilihin';

  @override
  String get clear => 'Burahin';

  @override
  String get exitProjectTitle => 'Lumabas sa proyekto';

  @override
  String get exitProjectBody => 'Ise-save ang iyong proyekto bago ka umalis.';

  @override
  String get stay => 'Manatili';

  @override
  String get saveAndExit => 'I-save at Lumabas';

  @override
  String get instSoftKey => 'Soft Key';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Warm Synth';

  @override
  String get instBells => 'Kampana';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Plawta';

  @override
  String get instStrings => 'Strings';

  @override
  String get instChime => 'Chime';

  @override
  String get instBass => 'Bass';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bass';

  @override
  String get instGuitar => 'Gitara';

  @override
  String get instSaxophone => 'Saxophone';

  @override
  String get brushPen => 'Panulat';

  @override
  String get brushPencil => 'Lapis';

  @override
  String get brushMarker => 'Marker';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Tuldok';

  @override
  String get brushPaintbrush => 'Brotsa';

  @override
  String get sizeExtraSmall => 'Napakaliit';

  @override
  String get sizeSmall => 'Maliit';

  @override
  String get sizeMedium => 'Katamtaman';

  @override
  String get sizeLarge => 'Malaki';

  @override
  String get sizeExtraLarge => 'Napakalaki';

  @override
  String get sizeHuge => 'Higante';

  @override
  String get scalePentatonic => 'Pentatonic';

  @override
  String get scaleMajor => 'Major';

  @override
  String get scaleMinor => 'Minor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Chromatic';

  @override
  String get scaleMinorPentatonic => 'Minor Pentatonic';

  @override
  String get scaleHarmonicMinor => 'Harmonic Minor';

  @override
  String get scaleDorian => 'Dorian';

  @override
  String get scalePhrygian => 'Phrygian';

  @override
  String get scaleLydian => 'Lydian';

  @override
  String get scaleMixolydian => 'Mixolydian';

  @override
  String get tplMushroom => 'Kabute Pop';

  @override
  String get tplSaucer => 'Flying Saucer';

  @override
  String get tplSailboat => 'Simoy ng Bangka';

  @override
  String get tplPixelArcade => '8-Bit Arcade';

  @override
  String get tplSunsetWaves => 'Alon ng Takipsilim';

  @override
  String get tplStarryChimes => 'Tunog ng Bituin';

  @override
  String get tplJazzCat => 'Hatinggabing Sax';

  @override
  String get tplPixelHeart => 'Tibok ng Pixel';

  @override
  String get rateApp => 'I-rate ang app';

  @override
  String get instMeow => 'Meow';

  @override
  String get instKitty => 'Kuting';

  @override
  String get instPurrBass => 'Purr Bass';

  @override
  String get tplMeowCat => 'Pusang Meow';

  @override
  String get tplPixelKitty => 'Pixel Kuting';
}
