// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Meow Sounds';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Draw a cat, hear a meow melody';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get onboardingTitle1 => 'Draw a melody';

  @override
  String get onboardingBody1 => 'Turn every stroke into sound.';

  @override
  String get onboardingFeatureDraw => 'Draw freely';

  @override
  String get onboardingFeatureHear => 'Hear it';

  @override
  String get onboardingFeatureFun => 'Have fun';

  @override
  String get onboardingTitle2 => 'Create your way';

  @override
  String get onboardingBody2 => 'Try flowing lines or playful pixels.';

  @override
  String get onboardingFeatureSwitch => 'Switch modes';

  @override
  String get onboardingTitle3 => 'Make it yours';

  @override
  String get onboardingBody3 => 'Pick a template, colors and instruments.';

  @override
  String get onboardingFeatureTemplates => 'Templates';

  @override
  String get onboardingFeatureColors => 'Colors';

  @override
  String get onboardingFeatureInstruments => 'Instruments';

  @override
  String get tabHome => 'Home';

  @override
  String get tabLibrary => 'Library';

  @override
  String get tabDrafts => 'Drafts';

  @override
  String get tabSettings => 'Settings';

  @override
  String get startCreating => 'Start Creating';

  @override
  String get modeLine => 'Line';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Trend';

  @override
  String get sectionFunIdeas => 'Fun Ideas';

  @override
  String get newMelodyTitle => 'New melody';

  @override
  String get newMelodySubtitle =>
      'Pick a mode and an instrument for your first stroke';

  @override
  String get startDrawing => 'Start drawing';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'All';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get noExportsTitle => 'No exports yet';

  @override
  String get noExportsBody =>
      'Tap Export inside any drawing to save WAV audio or MIDI notes.';

  @override
  String get noDraftsTitle => 'No drafts saved yet';

  @override
  String get noDraftsBody =>
      'Start a new drawing from Home and save it to continue editing anytime.';

  @override
  String get untitledMelody => 'Untitled Melody';

  @override
  String get sectionGeneral => 'General';

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose the language';

  @override
  String get systemDefaultLanguage => 'System Default';

  @override
  String get apply => 'Apply';

  @override
  String get sectionSupport => 'Support';

  @override
  String get shareApp => 'Share app';

  @override
  String get shareAppText =>
      'Draw a cat, hear a meow melody with Draw Cat Music: Meow Sounds!';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String appVersion(String version) {
    return 'APP VERSION $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Unlock $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Watch $total short videos ($watched/$total completed) to unlock $feature permanently.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total watched';
  }

  @override
  String get loadingAd => 'Loading Ad...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Watch Short Video ($watched/$total)';
  }

  @override
  String get notNow => 'Not now';

  @override
  String get rewardWatchFullVideo =>
      'Watch the entire video to count toward unlocking. Try again when ready.';

  @override
  String get rewardMobileOnly =>
      'Rewarded ads are available on iOS and Android devices.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Great! $count more short videos left to unlock.',
      one: 'Great! 1 more short video left to unlock.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Watch $total ads to unlock)';
  }

  @override
  String get exportButton => 'Export';

  @override
  String get wobblyLinesOn => 'Wobbly lines: on';

  @override
  String get wobblyLinesOff => 'Wobbly lines: off';

  @override
  String get gridOn => 'Grid: on';

  @override
  String get gridOff => 'Grid: off';

  @override
  String get drawTypeTitle => 'Draw Type';

  @override
  String get lineSubtitle => 'Freehand strokes';

  @override
  String get pixelSubtitle => 'Playful cubes';

  @override
  String get backingBeatsTitle => 'Backing Beats';

  @override
  String get clearAll => 'Clear all';

  @override
  String get beatDrumKit => 'Drum kit';

  @override
  String get beatBass => 'Bass';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Drum Layers';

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
  String get keyTitle => 'Key';

  @override
  String get musicalScaleTitle => 'Musical Scale';

  @override
  String scaleTooltip(String scale) {
    return 'Scale ($scale)';
  }

  @override
  String get backgroundTitle => 'Background';

  @override
  String get canvasBackgroundTitle => 'Canvas Background';

  @override
  String get noBackground => 'No background';

  @override
  String get bgTabColor => 'Color';

  @override
  String get bgTabGradient => 'Gradient';

  @override
  String get bgTabPhoto => 'Photo';

  @override
  String get gallery => 'Gallery';

  @override
  String backgroundNumber(int number) {
    return 'Background #$number';
  }

  @override
  String get opacity => 'Opacity';

  @override
  String get eraser => 'Eraser';

  @override
  String get strokeSizeTitle => 'Stroke Size';

  @override
  String strokeSizeTooltip(String size) {
    return 'Stroke size: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Reset';
  }

  @override
  String get exportSheetTitle => 'Export your little creation.';

  @override
  String get exportSheetSubtitle => 'Everything is created on this device.';

  @override
  String get exportWavTitle => 'Audio recording (WAV)';

  @override
  String get exportWavSubtitle => 'One loop + release tail (44.1 kHz)';

  @override
  String get exportMidiTitle => 'Music notes (MIDI)';

  @override
  String get exportMidiSubtitle => 'Standard .mid file for DAWs';

  @override
  String get saveDraftTitle => 'Save Draft';

  @override
  String get saveDraftSubtitle => 'Reusable project in your Drafts tab';

  @override
  String get projectSaved => 'Project saved';

  @override
  String exportedToLibrary(String format) {
    return '$format exported to Library';
  }

  @override
  String get share => 'Share';

  @override
  String get refreshDrawingTitle => 'Refresh Drawing?';

  @override
  String get refreshDrawingBody =>
      'Clear this drawing. This action cannot be undone.';

  @override
  String get keepIt => 'Keep It';

  @override
  String get clear => 'Clear';

  @override
  String get exitProjectTitle => 'Exit the project';

  @override
  String get exitProjectBody =>
      'Your project will be saved before you leave this screen.';

  @override
  String get stay => 'Stay';

  @override
  String get saveAndExit => 'Save & Exit';

  @override
  String get instSoftKey => 'Soft Key';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Warm Synth';

  @override
  String get instBells => 'Bells';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Flute';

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
  String get instGuitar => 'Guitar';

  @override
  String get instSaxophone => 'Saxophone';

  @override
  String get brushPen => 'Pen';

  @override
  String get brushPencil => 'Pencil';

  @override
  String get brushMarker => 'Marker';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Dotted';

  @override
  String get brushPaintbrush => 'Paintbrush';

  @override
  String get sizeExtraSmall => 'Extra small';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeExtraLarge => 'Extra large';

  @override
  String get sizeHuge => 'Huge';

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
  String get tplMushroom => 'Mushroom Pop';

  @override
  String get tplSaucer => 'Flying Saucer';

  @override
  String get tplSailboat => 'Sailboat Breeze';

  @override
  String get tplPixelArcade => '8-Bit Arcade';

  @override
  String get tplSunsetWaves => 'Sunset Waves';

  @override
  String get tplStarryChimes => 'Starry Chimes';

  @override
  String get tplJazzCat => 'Midnight Sax';

  @override
  String get tplPixelHeart => 'Pixel Heartbeat';

  @override
  String get rateApp => 'Rate App';

  @override
  String get instMeow => 'Meow';

  @override
  String get instKitty => 'Kitty';

  @override
  String get instPurrBass => 'Purr Bass';

  @override
  String get tplMeowCat => 'Meow Cat';

  @override
  String get tplPixelKitty => 'Pixel Kitty';
}
