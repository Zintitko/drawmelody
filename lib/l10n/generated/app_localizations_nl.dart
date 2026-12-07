// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Miauw Geluiden';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Teken een kat, hoor een miauw-melodie';

  @override
  String get skip => 'Overslaan';

  @override
  String get next => 'Volgende';

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get onboardingTitle1 => 'Teken een melodie';

  @override
  String get onboardingBody1 => 'Verander elke lijn in geluid.';

  @override
  String get onboardingFeatureDraw => 'Vrij tekenen';

  @override
  String get onboardingFeatureHear => 'Direct horen';

  @override
  String get onboardingFeatureFun => 'Plezier maken';

  @override
  String get onboardingTitle2 => 'Creëer op jouw manier';

  @override
  String get onboardingBody2 => 'Probeer vloeiende lijnen of speelse pixels.';

  @override
  String get onboardingFeatureSwitch => 'Wissel modus';

  @override
  String get onboardingTitle3 => 'Maak het helemaal eigen';

  @override
  String get onboardingBody3 => 'Kies een sjabloon, kleuren en instrumenten.';

  @override
  String get onboardingFeatureTemplates => 'Sjablonen';

  @override
  String get onboardingFeatureColors => 'Kleuren';

  @override
  String get onboardingFeatureInstruments => 'Instrumenten';

  @override
  String get tabHome => 'Start';

  @override
  String get tabLibrary => 'Bibliotheek';

  @override
  String get tabDrafts => 'Concepten';

  @override
  String get tabSettings => 'Instellingen';

  @override
  String get startCreating => 'Begin met maken';

  @override
  String get modeLine => 'Lijn';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Populair';

  @override
  String get sectionFunIdeas => 'Leuke ideeën';

  @override
  String get newMelodyTitle => 'Nieuwe melodie';

  @override
  String get newMelodySubtitle =>
      'Kies een modus en instrument voor je eerste lijn';

  @override
  String get startDrawing => 'Begin met tekenen';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Alles';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get noExportsTitle => 'Nog geen exports';

  @override
  String get noExportsBody =>
      'Tik op Exporteren in een tekening om WAV-audio of MIDI-noten op te slaan.';

  @override
  String get noDraftsTitle => 'Nog geen concepten';

  @override
  String get noDraftsBody =>
      'Start een nieuwe tekening op Start en sla deze op om later verder te gaan.';

  @override
  String get untitledMelody => 'Naamloze melodie';

  @override
  String get sectionGeneral => 'Algemeen';

  @override
  String get language => 'Taal';

  @override
  String get chooseLanguage => 'Kies een taal';

  @override
  String get systemDefaultLanguage => 'Systeemstandaard';

  @override
  String get apply => 'Toepassen';

  @override
  String get sectionSupport => 'Ondersteuning';

  @override
  String get shareApp => 'App delen';

  @override
  String get shareAppText =>
      'Teken een kat en maak schattige miauw-muziek met Draw Cat Music: Miauw Geluiden!';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String appVersion(String version) {
    return 'APP-VERSIE $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature ontgrendelen';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Bekijk $total korte video\'s ($watched/$total voltooid) om $feature permanent te ontgrendelen.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total bekeken';
  }

  @override
  String get loadingAd => 'Advertentie laden...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Korte video bekijken ($watched/$total)';
  }

  @override
  String get notNow => 'Niet nu';

  @override
  String get rewardWatchFullVideo =>
      'Bekijk de hele video om mee te tellen voor ontgrendeling. Probeer het opnieuw.';

  @override
  String get rewardMobileOnly =>
      'Beloningsadvertenties zijn beschikbaar op iOS en Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geweldig! Nog $count korte video\'s te gaan om te ontgrendelen.',
      one: 'Geweldig! Nog 1 korte video te gaan om te ontgrendelen.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Bekijk $total advertenties om te ontgrendelen)';
  }

  @override
  String get exportButton => 'Exporteren';

  @override
  String get wobblyLinesOn => 'Speelse lijnen: aan';

  @override
  String get wobblyLinesOff => 'Speelse lijnen: uit';

  @override
  String get gridOn => 'Raster: aan';

  @override
  String get gridOff => 'Raster: uit';

  @override
  String get drawTypeTitle => 'Tekenmodus';

  @override
  String get lineSubtitle => 'Vrije lijnen';

  @override
  String get pixelSubtitle => 'Speelse blokjes';

  @override
  String get backingBeatsTitle => 'Achtergrondbeats';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get beatDrumKit => 'Drumstel';

  @override
  String get beatBass => 'Bas';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Drumlagen';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat achtsten';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Toonsoort';

  @override
  String get musicalScaleTitle => 'Toonladder';

  @override
  String scaleTooltip(String scale) {
    return 'Toonladder ($scale)';
  }

  @override
  String get backgroundTitle => 'Achtergrond';

  @override
  String get canvasBackgroundTitle => 'Canvasachtergrond';

  @override
  String get noBackground => 'Geen achtergrond';

  @override
  String get bgTabColor => 'Kleur';

  @override
  String get bgTabGradient => 'Verloop';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galerij';

  @override
  String backgroundNumber(int number) {
    return 'Achtergrond #$number';
  }

  @override
  String get opacity => 'Dekking';

  @override
  String get eraser => 'Gum';

  @override
  String get strokeSizeTitle => 'Lijndikte';

  @override
  String strokeSizeTooltip(String size) {
    return 'Lijndikte: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Herstel';
  }

  @override
  String get exportSheetTitle => 'Exporteer je creatie.';

  @override
  String get exportSheetSubtitle =>
      'Alles wordt lokaal op je apparaat gemaakt.';

  @override
  String get exportWavTitle => 'Audio-opname (WAV)';

  @override
  String get exportWavSubtitle => 'Volledige loop + nagalm (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Muzieknoten (MIDI)';

  @override
  String get exportMidiSubtitle => 'Standaard .mid-bestand voor DAW\'s';

  @override
  String get saveDraftTitle => 'Concept opslaan';

  @override
  String get saveDraftSubtitle => 'Bewerkbaar project in je tabblad Concepten';

  @override
  String get projectSaved => 'Project opgeslagen';

  @override
  String exportedToLibrary(String format) {
    return '$format geëxporteerd naar Bibliotheek';
  }

  @override
  String get share => 'Delen';

  @override
  String get refreshDrawingTitle => 'Tekening wissen?';

  @override
  String get refreshDrawingBody =>
      'Deze tekening wordt gewist. Dit kan niet ongedaan worden gemaakt.';

  @override
  String get keepIt => 'Bewaren';

  @override
  String get clear => 'Wissen';

  @override
  String get exitProjectTitle => 'Project verlaten';

  @override
  String get exitProjectBody =>
      'Je project wordt opgeslagen voordat je dit scherm verlaat.';

  @override
  String get stay => 'Blijven';

  @override
  String get saveAndExit => 'Opslaan en sluiten';

  @override
  String get instSoftKey => 'Zachte toetsen';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Warme synth';

  @override
  String get instBells => 'Bellen';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Fluit';

  @override
  String get instStrings => 'Strijkers';

  @override
  String get instChime => 'Klokkenspel';

  @override
  String get instBass => 'Bas';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synthbas';

  @override
  String get instGuitar => 'Gitaar';

  @override
  String get instSaxophone => 'Saxofoon';

  @override
  String get brushPen => 'Pen';

  @override
  String get brushPencil => 'Potlood';

  @override
  String get brushMarker => 'Stift';

  @override
  String get brushSpray => 'Spuitbus';

  @override
  String get brushDotted => 'Gestippeld';

  @override
  String get brushPaintbrush => 'Penseel';

  @override
  String get sizeExtraSmall => 'Zeer dun';

  @override
  String get sizeSmall => 'Dun';

  @override
  String get sizeMedium => 'Normaal';

  @override
  String get sizeLarge => 'Dik';

  @override
  String get sizeExtraLarge => 'Zeer dik';

  @override
  String get sizeHuge => 'Enorm';

  @override
  String get scalePentatonic => 'Pentatonisch';

  @override
  String get scaleMajor => 'Majeur';

  @override
  String get scaleMinor => 'Mineur';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Chromatisch';

  @override
  String get scaleMinorPentatonic => 'Mineur pentatonisch';

  @override
  String get scaleHarmonicMinor => 'Harmonisch mineur';

  @override
  String get scaleDorian => 'Dorisch';

  @override
  String get scalePhrygian => 'Frygisch';

  @override
  String get scaleLydian => 'Lydisch';

  @override
  String get scaleMixolydian => 'Mixolydisch';

  @override
  String get tplMushroom => 'Paddenstoel Pop';

  @override
  String get tplSaucer => 'Vliegende Schotel';

  @override
  String get tplSailboat => 'Zeilbootbries';

  @override
  String get tplPixelArcade => '8-Bit Arcade';

  @override
  String get tplSunsetWaves => 'Avondgolven';

  @override
  String get tplStarryChimes => 'Sterrenklokken';

  @override
  String get tplJazzCat => 'Middernacht-sax';

  @override
  String get tplPixelHeart => 'Pixelhartslag';

  @override
  String get rateApp => 'App beoordelen';

  @override
  String get instMeow => 'Miauw';

  @override
  String get instKitty => 'Kitten';

  @override
  String get instPurrBass => 'Spin-Bas';

  @override
  String get tplMeowCat => 'Miauw Kat';

  @override
  String get tplPixelKitty => 'Pixel Kitten';
}
