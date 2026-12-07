// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Suoni Miao';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Disegna un gatto, ascolta musica miao';

  @override
  String get skip => 'Salta';

  @override
  String get next => 'Avanti';

  @override
  String get getStarted => 'Inizia';

  @override
  String get onboardingTitle1 => 'Disegna una melodia';

  @override
  String get onboardingBody1 => 'Trasforma ogni tratto in musica.';

  @override
  String get onboardingFeatureDraw => 'Disegna libero';

  @override
  String get onboardingFeatureHear => 'Ascolta subito';

  @override
  String get onboardingFeatureFun => 'Divertiti';

  @override
  String get onboardingTitle2 => 'Crea a modo tuo';

  @override
  String get onboardingBody2 => 'Prova linee fluide o pixel giocosi.';

  @override
  String get onboardingFeatureSwitch => 'Cambia modalità';

  @override
  String get onboardingTitle3 => 'Rendilo tuo';

  @override
  String get onboardingBody3 => 'Scegli un modello, colori e strumenti.';

  @override
  String get onboardingFeatureTemplates => 'Modelli';

  @override
  String get onboardingFeatureColors => 'Colori';

  @override
  String get onboardingFeatureInstruments => 'Strumenti';

  @override
  String get tabHome => 'Home';

  @override
  String get tabLibrary => 'Libreria';

  @override
  String get tabDrafts => 'Bozze';

  @override
  String get tabSettings => 'Impostazioni';

  @override
  String get startCreating => 'Inizia a creare';

  @override
  String get modeLine => 'Linea';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Di tendenza';

  @override
  String get sectionFunIdeas => 'Idee creative';

  @override
  String get newMelodyTitle => 'Nuova melodia';

  @override
  String get newMelodySubtitle =>
      'Scegli una modalità e uno strumento per il primo tratto';

  @override
  String get startDrawing => 'Inizia a disegnare';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Tutti';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count elementi';
  }

  @override
  String get noExportsTitle => 'Nessuna esportazione';

  @override
  String get noExportsBody =>
      'Tocca Esporta in un disegno per salvare audio WAV o note MIDI.';

  @override
  String get noDraftsTitle => 'Nessuna bozza salvata';

  @override
  String get noDraftsBody =>
      'Avvia un nuovo disegno dalla Home e salvalo per continuare quando vuoi.';

  @override
  String get untitledMelody => 'Melodia senza titolo';

  @override
  String get sectionGeneral => 'Generale';

  @override
  String get language => 'Lingua';

  @override
  String get chooseLanguage => 'Scegli la lingua';

  @override
  String get systemDefaultLanguage => 'Lingua di sistema';

  @override
  String get apply => 'Applica';

  @override
  String get sectionSupport => 'Supporto';

  @override
  String get shareApp => 'Condividi app';

  @override
  String get shareAppText =>
      'Disegna un gatto e crea melodie miao con Draw Cat Music: Suoni Miao!';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String appVersion(String version) {
    return 'VERSIONE APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Sblocca $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Guarda $total brevi video ($watched/$total completati) per sbloccare $feature per sempre.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total visti';
  }

  @override
  String get loadingAd => 'Caricamento annuncio...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Guarda video breve ($watched/$total)';
  }

  @override
  String get notNow => 'Non ora';

  @override
  String get rewardWatchFullVideo =>
      'Guarda tutto il video per contare lo sblocco. Riprova quando sei pronto.';

  @override
  String get rewardMobileOnly =>
      'Gli annunci con premio sono disponibili su iOS e Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ottimo! Mancano $count brevi video per sbloccare.',
      one: 'Ottimo! Manca solo 1 breve video per sbloccare.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Guarda $total annunci per sbloccare)';
  }

  @override
  String get exportButton => 'Esporta';

  @override
  String get wobblyLinesOn => 'Linee animate: attive';

  @override
  String get wobblyLinesOff => 'Linee animate: disattive';

  @override
  String get gridOn => 'Griglia: attiva';

  @override
  String get gridOff => 'Griglia: disattiva';

  @override
  String get drawTypeTitle => 'Tipo di disegno';

  @override
  String get lineSubtitle => 'Tratti a mano libera';

  @override
  String get pixelSubtitle => 'Cubetti giocosi';

  @override
  String get backingBeatsTitle => 'Ritmi di base';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get beatDrumKit => 'Batteria';

  @override
  String get beatBass => 'Basso';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Livelli batteria';

  @override
  String get drumKick => 'Cassa';

  @override
  String get drumSnare => 'Rullante';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat ottavi';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonalità';

  @override
  String get musicalScaleTitle => 'Scala musicale';

  @override
  String scaleTooltip(String scale) {
    return 'Scala ($scale)';
  }

  @override
  String get backgroundTitle => 'Sfondo';

  @override
  String get canvasBackgroundTitle => 'Sfondo tela';

  @override
  String get noBackground => 'Nessuno sfondo';

  @override
  String get bgTabColor => 'Colore';

  @override
  String get bgTabGradient => 'Sfumatura';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galleria';

  @override
  String backgroundNumber(int number) {
    return 'Sfondo #$number';
  }

  @override
  String get opacity => 'Opacità';

  @override
  String get eraser => 'Gomma';

  @override
  String get strokeSizeTitle => 'Spessore tratto';

  @override
  String strokeSizeTooltip(String size) {
    return 'Spessore: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Ripristina';
  }

  @override
  String get exportSheetTitle => 'Esporta la tua creazione.';

  @override
  String get exportSheetSubtitle => 'Tutto viene creato sul tuo dispositivo.';

  @override
  String get exportWavTitle => 'Registrazione audio (WAV)';

  @override
  String get exportWavSubtitle => 'Un loop + coda sonora (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Note musicali (MIDI)';

  @override
  String get exportMidiSubtitle => 'File .mid standard per DAW';

  @override
  String get saveDraftTitle => 'Salva bozza';

  @override
  String get saveDraftSubtitle => 'Progetto modificabile nella scheda Bozze';

  @override
  String get projectSaved => 'Progetto salvato';

  @override
  String exportedToLibrary(String format) {
    return '$format esportato nella Libreria';
  }

  @override
  String get share => 'Condividi';

  @override
  String get refreshDrawingTitle => 'Cancellare il disegno?';

  @override
  String get refreshDrawingBody =>
      'Il disegno verrà cancellato. Azione irreversibile.';

  @override
  String get keepIt => 'Mantieni';

  @override
  String get clear => 'Cancella';

  @override
  String get exitProjectTitle => 'Esci dal progetto';

  @override
  String get exitProjectBody => 'Il progetto sarà salvato prima di uscire.';

  @override
  String get stay => 'Resta';

  @override
  String get saveAndExit => 'Salva ed esci';

  @override
  String get instSoftKey => 'Tasti morbidi';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synth caldo';

  @override
  String get instBells => 'Campane';

  @override
  String get instPluck => 'Pizzicato';

  @override
  String get instFlute => 'Flauto';

  @override
  String get instStrings => 'Archi';

  @override
  String get instChime => 'Carillon';

  @override
  String get instBass => 'Basso';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bass';

  @override
  String get instGuitar => 'Chitarra';

  @override
  String get instSaxophone => 'Sassofono';

  @override
  String get brushPen => 'Penna';

  @override
  String get brushPencil => 'Matita';

  @override
  String get brushMarker => 'Pennarello';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Punteggiato';

  @override
  String get brushPaintbrush => 'Pennello';

  @override
  String get sizeExtraSmall => 'Sottilissimo';

  @override
  String get sizeSmall => 'Sottile';

  @override
  String get sizeMedium => 'Medio';

  @override
  String get sizeLarge => 'Spesso';

  @override
  String get sizeExtraLarge => 'Molto spesso';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get scalePentatonic => 'Pentatonica';

  @override
  String get scaleMajor => 'Maggiore';

  @override
  String get scaleMinor => 'Minore';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Cromatica';

  @override
  String get scaleMinorPentatonic => 'Pentatonica minore';

  @override
  String get scaleHarmonicMinor => 'Minore armonica';

  @override
  String get scaleDorian => 'Dorica';

  @override
  String get scalePhrygian => 'Frigia';

  @override
  String get scaleLydian => 'Lidia';

  @override
  String get scaleMixolydian => 'Misolidia';

  @override
  String get tplMushroom => 'Fungo Pop';

  @override
  String get tplSaucer => 'Disco Volante';

  @override
  String get tplSailboat => 'Brezza in Barca';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Onde al Tramonto';

  @override
  String get tplStarryChimes => 'Campane Stellate';

  @override
  String get tplJazzCat => 'Sax di Mezzanotte';

  @override
  String get tplPixelHeart => 'Battito Pixel';

  @override
  String get rateApp => 'Valuta l’app';

  @override
  String get instMeow => 'Miao';

  @override
  String get instKitty => 'Gattino';

  @override
  String get instPurrBass => 'Basso Fusa';

  @override
  String get tplMeowCat => 'Gatto Miao';

  @override
  String get tplPixelKitty => 'Gattino Pixel';
}
