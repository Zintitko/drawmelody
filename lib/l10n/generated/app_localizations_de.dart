// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Miau Töne';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Mal eine Katze, hör eine Miau-Melodie';

  @override
  String get skip => 'Überspringen';

  @override
  String get next => 'Weiter';

  @override
  String get getStarted => 'Los geht\'s';

  @override
  String get onboardingTitle1 => 'Zeichne eine Melodie';

  @override
  String get onboardingBody1 => 'Verwandle jeden Strich in Musik.';

  @override
  String get onboardingFeatureDraw => 'Frei zeichnen';

  @override
  String get onboardingFeatureHear => 'Sofort hören';

  @override
  String get onboardingFeatureFun => 'Viel Spaß';

  @override
  String get onboardingTitle2 => 'Dein eigener Stil';

  @override
  String get onboardingBody2 =>
      'Probiere fließende Linien oder verspielte Pixel.';

  @override
  String get onboardingFeatureSwitch => 'Modus wechseln';

  @override
  String get onboardingTitle3 => 'Mach es zu deinem';

  @override
  String get onboardingBody3 => 'Wähle Vorlagen, Farben und Instrumente.';

  @override
  String get onboardingFeatureTemplates => 'Vorlagen';

  @override
  String get onboardingFeatureColors => 'Farben';

  @override
  String get onboardingFeatureInstruments => 'Instrumente';

  @override
  String get tabHome => 'Start';

  @override
  String get tabLibrary => 'Mediathek';

  @override
  String get tabDrafts => 'Entwürfe';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get startCreating => 'Jetzt starten';

  @override
  String get modeLine => 'Linie';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Trends';

  @override
  String get sectionFunIdeas => 'Kreative Ideen';

  @override
  String get newMelodyTitle => 'Neue Melodie';

  @override
  String get newMelodySubtitle =>
      'Wähle Modus und Instrument für deinen ersten Strich';

  @override
  String get startDrawing => 'Zeichnen starten';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Alle';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count Einträge';
  }

  @override
  String get noExportsTitle => 'Noch keine Exporte';

  @override
  String get noExportsBody =>
      'Tippe im Zeichenmodus auf Exportieren, um WAV-Audio oder MIDI-Noten zu speichern.';

  @override
  String get noDraftsTitle => 'Noch keine Entwürfe';

  @override
  String get noDraftsBody =>
      'Starte eine neue Zeichnung auf Start und speichere sie für später.';

  @override
  String get untitledMelody => 'Unbenannte Melodie';

  @override
  String get sectionGeneral => 'Allgemein';

  @override
  String get language => 'Sprache';

  @override
  String get chooseLanguage => 'Sprache wählen';

  @override
  String get systemDefaultLanguage => 'Systemstandard';

  @override
  String get apply => 'Übernehmen';

  @override
  String get sectionSupport => 'Support';

  @override
  String get shareApp => 'App teilen';

  @override
  String get shareAppText =>
      'Male eine Katze und komponiere süße Miau-Melodien mit Draw Cat Music: Miau Töne!';

  @override
  String get privacyPolicy => 'Datenschutz';

  @override
  String appVersion(String version) {
    return 'APP-VERSION $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature freischalten';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Sieh dir $total kurze Videos an ($watched/$total abgeschlossen), um $feature dauerhaft freizuschalten.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total angesehen';
  }

  @override
  String get loadingAd => 'Werbung wird geladen...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Kurzes Video ansehen ($watched/$total)';
  }

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get rewardWatchFullVideo =>
      'Sieh dir das ganze Video an, damit es zählt. Versuche es erneut.';

  @override
  String get rewardMobileOnly =>
      'Belohnungsvideos sind auf iOS- und Android-Geräten verfügbar.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Super! Noch $count kurze Videos bis zur Freischaltung.',
      one: 'Super! Noch 1 kurzes Video bis zur Freischaltung.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature ($total Videos ansehen zum Freischalten)';
  }

  @override
  String get exportButton => 'Exportieren';

  @override
  String get wobblyLinesOn => 'Lebendige Linien: ein';

  @override
  String get wobblyLinesOff => 'Lebendige Linien: aus';

  @override
  String get gridOn => 'Raster: ein';

  @override
  String get gridOff => 'Raster: aus';

  @override
  String get drawTypeTitle => 'Zeichenmodus';

  @override
  String get lineSubtitle => 'Freihandlinien';

  @override
  String get pixelSubtitle => 'Verspielte Pixel';

  @override
  String get backingBeatsTitle => 'Begleit-Beats';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get beatDrumKit => 'Schlagzeug';

  @override
  String get beatBass => 'Bass';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Drum-Spuren';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Hi-Hat';

  @override
  String get drumHiHatEighths => 'Hi-Hat Achtel';

  @override
  String get drumOpenHat => 'Open Hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonart';

  @override
  String get musicalScaleTitle => 'Tonleiter';

  @override
  String scaleTooltip(String scale) {
    return 'Tonleiter ($scale)';
  }

  @override
  String get backgroundTitle => 'Hintergrund';

  @override
  String get canvasBackgroundTitle => 'Leinwand-Hintergrund';

  @override
  String get noBackground => 'Kein Hintergrund';

  @override
  String get bgTabColor => 'Farbe';

  @override
  String get bgTabGradient => 'Verlauf';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galerie';

  @override
  String backgroundNumber(int number) {
    return 'Hintergrund #$number';
  }

  @override
  String get opacity => 'Deckkraft';

  @override
  String get eraser => 'Radiergummi';

  @override
  String get strokeSizeTitle => 'Strichstärke';

  @override
  String strokeSizeTooltip(String size) {
    return 'Strichstärke: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Zurücksetzen';
  }

  @override
  String get exportSheetTitle => 'Exportiere dein Werk.';

  @override
  String get exportSheetSubtitle =>
      'Alles wird direkt auf diesem Gerät erstellt.';

  @override
  String get exportWavTitle => 'Audioaufnahme (WAV)';

  @override
  String get exportWavSubtitle => 'Ein Loop + Ausklang (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Musiknoten (MIDI)';

  @override
  String get exportMidiSubtitle => 'Standard-.mid-Datei für DAWs';

  @override
  String get saveDraftTitle => 'Entwurf speichern';

  @override
  String get saveDraftSubtitle => 'Bearbeitbares Projekt unter Entwürfe';

  @override
  String get projectSaved => 'Projekt gespeichert';

  @override
  String exportedToLibrary(String format) {
    return '$format in Mediathek exportiert';
  }

  @override
  String get share => 'Teilen';

  @override
  String get refreshDrawingTitle => 'Zeichnung löschen?';

  @override
  String get refreshDrawingBody =>
      'Diese Zeichnung wird gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get keepIt => 'Behalten';

  @override
  String get clear => 'Löschen';

  @override
  String get exitProjectTitle => 'Projekt verlassen';

  @override
  String get exitProjectBody =>
      'Dein Projekt wird vor dem Verlassen gespeichert.';

  @override
  String get stay => 'Bleiben';

  @override
  String get saveAndExit => 'Speichern & Verlassen';

  @override
  String get instSoftKey => 'Soft-Keys';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Warmer Synth';

  @override
  String get instBells => 'Glocken';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Flöte';

  @override
  String get instStrings => 'Streicher';

  @override
  String get instChime => 'Glockenspiel';

  @override
  String get instBass => 'Bass';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth-Bass';

  @override
  String get instGuitar => 'Gitarre';

  @override
  String get instSaxophone => 'Saxophon';

  @override
  String get brushPen => 'Stift';

  @override
  String get brushPencil => 'Bleistift';

  @override
  String get brushMarker => 'Marker';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Gepunktet';

  @override
  String get brushPaintbrush => 'Pinsel';

  @override
  String get sizeExtraSmall => 'Sehr dünn';

  @override
  String get sizeSmall => 'Dünn';

  @override
  String get sizeMedium => 'Mittel';

  @override
  String get sizeLarge => 'Dick';

  @override
  String get sizeExtraLarge => 'Sehr dick';

  @override
  String get sizeHuge => 'Riesig';

  @override
  String get scalePentatonic => 'Pentatonisch';

  @override
  String get scaleMajor => 'Dur';

  @override
  String get scaleMinor => 'Moll';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Chromatisch';

  @override
  String get scaleMinorPentatonic => 'Moll-Pentatonik';

  @override
  String get scaleHarmonicMinor => 'Harmonisch Moll';

  @override
  String get scaleDorian => 'Dorisch';

  @override
  String get scalePhrygian => 'Phrygisch';

  @override
  String get scaleLydian => 'Lydisch';

  @override
  String get scaleMixolydian => 'Mixolydisch';

  @override
  String get tplMushroom => 'Pilz-Pop';

  @override
  String get tplSaucer => 'Fliegende Untertasse';

  @override
  String get tplSailboat => 'Segelboot-Brise';

  @override
  String get tplPixelArcade => '8-Bit-Arcade';

  @override
  String get tplSunsetWaves => 'Abendwellen';

  @override
  String get tplStarryChimes => 'Sternenglocken';

  @override
  String get tplJazzCat => 'Mitternachts-Sax';

  @override
  String get tplPixelHeart => 'Pixel-Herzschlag';

  @override
  String get rateApp => 'App bewerten';

  @override
  String get instMeow => 'Miau';

  @override
  String get instKitty => 'Kätzchen';

  @override
  String get instPurrBass => 'Schnurr-Bass';

  @override
  String get tplMeowCat => 'Miau-Katze';

  @override
  String get tplPixelKitty => 'Pixel-Kätzchen';
}
