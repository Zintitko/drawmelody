// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Sons Miaou';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Dessine un chat, écoute une mélodie miaou';

  @override
  String get skip => 'Passer';

  @override
  String get next => 'Suivant';

  @override
  String get getStarted => 'Commencer';

  @override
  String get onboardingTitle1 => 'Dessinez une mélodie';

  @override
  String get onboardingBody1 => 'Transformez chaque trait en musique.';

  @override
  String get onboardingFeatureDraw => 'Dessin libre';

  @override
  String get onboardingFeatureHear => 'Écoutez';

  @override
  String get onboardingFeatureFun => 'Amusez-vous';

  @override
  String get onboardingTitle2 => 'Créez à votre façon';

  @override
  String get onboardingBody2 =>
      'Essayez les traits fluides ou les pixels ludiques.';

  @override
  String get onboardingFeatureSwitch => 'Changer de mode';

  @override
  String get onboardingTitle3 => 'Personnalisez tout';

  @override
  String get onboardingBody3 =>
      'Choisissez un modèle, des couleurs et des instruments.';

  @override
  String get onboardingFeatureTemplates => 'Modèles';

  @override
  String get onboardingFeatureColors => 'Couleurs';

  @override
  String get onboardingFeatureInstruments => 'Instruments';

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabLibrary => 'Bibliothèque';

  @override
  String get tabDrafts => 'Brouillons';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get startCreating => 'Commencer à créer';

  @override
  String get modeLine => 'Ligne';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Tendances';

  @override
  String get sectionFunIdeas => 'Idées amusantes';

  @override
  String get newMelodyTitle => 'Nouvelle mélodie';

  @override
  String get newMelodySubtitle =>
      'Choisissez un mode et un instrument pour votre premier trait';

  @override
  String get startDrawing => 'Commencer à dessiner';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Tout';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count éléments';
  }

  @override
  String get noExportsTitle => 'Aucun export pour l\'instant';

  @override
  String get noExportsBody =>
      'Touchez Exporter dans un dessin pour enregistrer l\'audio WAV ou les notes MIDI.';

  @override
  String get noDraftsTitle => 'Aucun brouillon enregistré';

  @override
  String get noDraftsBody =>
      'Commencez un nouveau dessin depuis l\'Accueil et enregistrez-le pour le reprendre plus tard.';

  @override
  String get untitledMelody => 'Mélodie sans titre';

  @override
  String get sectionGeneral => 'Général';

  @override
  String get language => 'Langue';

  @override
  String get chooseLanguage => 'Choisir la langue';

  @override
  String get systemDefaultLanguage => 'Langue du système';

  @override
  String get apply => 'Appliquer';

  @override
  String get sectionSupport => 'Assistance';

  @override
  String get shareApp => 'Partager l\'app';

  @override
  String get shareAppText =>
      'Dessine un chat et crée des mélodies miaou avec Draw Cat Music: Sons Miaou !';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String appVersion(String version) {
    return 'VERSION DE L\'APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Débloquer $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Regardez $total courtes vidéos ($watched/$total vues) pour débloquer $feature définitivement.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total vues';
  }

  @override
  String get loadingAd => 'Chargement de la pub...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Voir une courte vidéo ($watched/$total)';
  }

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get rewardWatchFullVideo =>
      'Regardez la vidéo en entier pour valider le déblocage. Réessayez quand vous êtes prêt.';

  @override
  String get rewardMobileOnly =>
      'Les vidéos récompensées sont disponibles sur iOS et Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Super ! Encore $count courtes vidéos pour débloquer.',
      one: 'Super ! Plus qu\'une courte vidéo pour débloquer.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Regardez $total pubs pour débloquer)';
  }

  @override
  String get exportButton => 'Exporter';

  @override
  String get wobblyLinesOn => 'Lignes vivantes : activées';

  @override
  String get wobblyLinesOff => 'Lignes vivantes : désactivées';

  @override
  String get gridOn => 'Grille : activée';

  @override
  String get gridOff => 'Grille : désactivée';

  @override
  String get drawTypeTitle => 'Mode de dessin';

  @override
  String get lineSubtitle => 'Traits à main levée';

  @override
  String get pixelSubtitle => 'Cubes ludiques';

  @override
  String get backingBeatsTitle => 'Rythmes d\'accompagnement';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get beatDrumKit => 'Batterie';

  @override
  String get beatBass => 'Basse';

  @override
  String get beatArpeggio => 'Arpège';

  @override
  String get drumLayers => 'Pistes de batterie';

  @override
  String get drumKick => 'Grosse caisse';

  @override
  String get drumSnare => 'Caisse claire';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Charleston';

  @override
  String get drumHiHatEighths => 'Charleston croches';

  @override
  String get drumOpenHat => 'Charleston ouverte';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonalité';

  @override
  String get musicalScaleTitle => 'Gamme musicale';

  @override
  String scaleTooltip(String scale) {
    return 'Gamme ($scale)';
  }

  @override
  String get backgroundTitle => 'Arrière-plan';

  @override
  String get canvasBackgroundTitle => 'Fond du canevas';

  @override
  String get noBackground => 'Aucun fond';

  @override
  String get bgTabColor => 'Couleur';

  @override
  String get bgTabGradient => 'Dégradé';

  @override
  String get bgTabPhoto => 'Photo';

  @override
  String get gallery => 'Galerie';

  @override
  String backgroundNumber(int number) {
    return 'Fond #$number';
  }

  @override
  String get opacity => 'Opacité';

  @override
  String get eraser => 'Gomme';

  @override
  String get strokeSizeTitle => 'Épaisseur du trait';

  @override
  String strokeSizeTooltip(String size) {
    return 'Épaisseur : $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Réinit.';
  }

  @override
  String get exportSheetTitle => 'Exportez votre création.';

  @override
  String get exportSheetSubtitle =>
      'Tout est créé localement sur votre appareil.';

  @override
  String get exportWavTitle => 'Enregistrement audio (WAV)';

  @override
  String get exportWavSubtitle => 'Une boucle + résonance (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Notes musicales (MIDI)';

  @override
  String get exportMidiSubtitle => 'Fichier .mid standard pour DAW';

  @override
  String get saveDraftTitle => 'Enregistrer le brouillon';

  @override
  String get saveDraftSubtitle =>
      'Projet réutilisable dans l\'onglet Brouillons';

  @override
  String get projectSaved => 'Projet enregistré';

  @override
  String exportedToLibrary(String format) {
    return '$format exporté dans la Bibliothèque';
  }

  @override
  String get share => 'Partager';

  @override
  String get refreshDrawingTitle => 'Effacer le dessin ?';

  @override
  String get refreshDrawingBody =>
      'Ce dessin sera effacé. Cette action est irréversible.';

  @override
  String get keepIt => 'Garder';

  @override
  String get clear => 'Effacer';

  @override
  String get exitProjectTitle => 'Quitter le projet';

  @override
  String get exitProjectBody =>
      'Votre projet sera enregistré avant de quitter cet écran.';

  @override
  String get stay => 'Rester';

  @override
  String get saveAndExit => 'Enregistrer et quitter';

  @override
  String get instSoftKey => 'Clavier doux';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synthé chaud';

  @override
  String get instBells => 'Cloches';

  @override
  String get instPluck => 'Pincé';

  @override
  String get instFlute => 'Flûte';

  @override
  String get instStrings => 'Cordes';

  @override
  String get instChime => 'Carillon';

  @override
  String get instBass => 'Basse';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Basse synthé';

  @override
  String get instGuitar => 'Guitare';

  @override
  String get instSaxophone => 'Saxophone';

  @override
  String get brushPen => 'Stylo';

  @override
  String get brushPencil => 'Crayon';

  @override
  String get brushMarker => 'Feutre';

  @override
  String get brushSpray => 'Aérosol';

  @override
  String get brushDotted => 'Pointillé';

  @override
  String get brushPaintbrush => 'Pinceau';

  @override
  String get sizeExtraSmall => 'Très fin';

  @override
  String get sizeSmall => 'Fin';

  @override
  String get sizeMedium => 'Moyen';

  @override
  String get sizeLarge => 'Épais';

  @override
  String get sizeExtraLarge => 'Très épais';

  @override
  String get sizeHuge => 'Énorme';

  @override
  String get scalePentatonic => 'Pentatonique';

  @override
  String get scaleMajor => 'Majeure';

  @override
  String get scaleMinor => 'Mineure';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Chromatique';

  @override
  String get scaleMinorPentatonic => 'Pentatonique mineure';

  @override
  String get scaleHarmonicMinor => 'Mineure harmonique';

  @override
  String get scaleDorian => 'Dorienne';

  @override
  String get scalePhrygian => 'Phrygienne';

  @override
  String get scaleLydian => 'Lydienne';

  @override
  String get scaleMixolydian => 'Mixolydienne';

  @override
  String get tplMushroom => 'Champi Pop';

  @override
  String get tplSaucer => 'Soucoupe Volante';

  @override
  String get tplSailboat => 'Brise en Voilier';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Vagues au Crépuscule';

  @override
  String get tplStarryChimes => 'Carillon Étoilé';

  @override
  String get tplJazzCat => 'Sax de Minuit';

  @override
  String get tplPixelHeart => 'Cœur Pixel';

  @override
  String get rateApp => 'Noter l’app';

  @override
  String get instMeow => 'Miaou';

  @override
  String get instKitty => 'Chaton';

  @override
  String get instPurrBass => 'Basse Ronron';

  @override
  String get tplMeowCat => 'Chat Miaou';

  @override
  String get tplPixelKitty => 'Chaton Pixel';
}
