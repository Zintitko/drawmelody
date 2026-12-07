// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Dźwięki Miau';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Narysuj kota, usłysz melodię miau';

  @override
  String get skip => 'Pomiń';

  @override
  String get next => 'Dalej';

  @override
  String get getStarted => 'Zaczynamy';

  @override
  String get onboardingTitle1 => 'Narysuj melodię';

  @override
  String get onboardingBody1 => 'Zamień każdą kreskę w muzykę.';

  @override
  String get onboardingFeatureDraw => 'Rysuj swobodnie';

  @override
  String get onboardingFeatureHear => 'Słuchaj od razu';

  @override
  String get onboardingFeatureFun => 'Baw się dobrze';

  @override
  String get onboardingTitle2 => 'Twórz po swojemu';

  @override
  String get onboardingBody2 => 'Wypróbuj płynne linie lub zabawne piksele.';

  @override
  String get onboardingFeatureSwitch => 'Zmień tryb';

  @override
  String get onboardingTitle3 => 'Dopasuj do siebie';

  @override
  String get onboardingBody3 => 'Wybierz szablon, kolory i instrumenty.';

  @override
  String get onboardingFeatureTemplates => 'Szablony';

  @override
  String get onboardingFeatureColors => 'Kolory';

  @override
  String get onboardingFeatureInstruments => 'Instrumenty';

  @override
  String get tabHome => 'Start';

  @override
  String get tabLibrary => 'Biblioteka';

  @override
  String get tabDrafts => 'Szkice';

  @override
  String get tabSettings => 'Ustawienia';

  @override
  String get startCreating => 'Zacznij tworzyć';

  @override
  String get modeLine => 'Linia';

  @override
  String get modePixel => 'Piksel';

  @override
  String get sectionTrend => 'Na czasie';

  @override
  String get sectionFunIdeas => 'Ciekawe pomysły';

  @override
  String get newMelodyTitle => 'Nowa melodia';

  @override
  String get newMelodySubtitle =>
      'Wybierz tryb i instrument dla pierwszej kreski';

  @override
  String get startDrawing => 'Zacznij rysować';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count elem.';
  }

  @override
  String get noExportsTitle => 'Brak eksportów';

  @override
  String get noExportsBody =>
      'Stuknij Eksportuj na rysunku, aby zapisać dźwięk WAV lub nuty MIDI.';

  @override
  String get noDraftsTitle => 'Brak zapisanych szkiców';

  @override
  String get noDraftsBody =>
      'Rozpocznij nowy rysunek na ekranie Start i zapisz go na później.';

  @override
  String get untitledMelody => 'Melodia bez tytułu';

  @override
  String get sectionGeneral => 'Ogólne';

  @override
  String get language => 'Język';

  @override
  String get chooseLanguage => 'Wybierz język';

  @override
  String get systemDefaultLanguage => 'Domyślny systemu';

  @override
  String get apply => 'Zastosuj';

  @override
  String get sectionSupport => 'Wsparcie';

  @override
  String get shareApp => 'Udostępnij aplikację';

  @override
  String get shareAppText =>
      'Narysuj kota i twórz melodie miau z aplikacją Draw Cat Music: Dźwięki Miau!';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String appVersion(String version) {
    return 'WERSJA APLIKACJI $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Odblokuj: $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Obejrzyj $total krótkie filmy ($watched/$total ukończone), aby na stałe odblokować $feature.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'Obejrzano $watched / $total';
  }

  @override
  String get loadingAd => 'Ładowanie reklamy...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Obejrzyj krótki film ($watched/$total)';
  }

  @override
  String get notNow => 'Nie teraz';

  @override
  String get rewardWatchFullVideo =>
      'Obejrzyj cały film, aby zaliczyć postęp. Spróbuj ponownie.';

  @override
  String get rewardMobileOnly =>
      'Reklamy z nagrodą są dostępne na urządzeniach iOS i Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Super! Zostało jeszcze $count krótkich filmów do odblokowania.',
      one: 'Super! Został jeszcze tylko 1 krótki film do odblokowania.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Obejrzyj $total reklamy, aby odblokować)';
  }

  @override
  String get exportButton => 'Eksportuj';

  @override
  String get wobblyLinesOn => 'Falujące linie: wł.';

  @override
  String get wobblyLinesOff => 'Falujące linie: wył.';

  @override
  String get gridOn => 'Siatka: wł.';

  @override
  String get gridOff => 'Siatka: wył.';

  @override
  String get drawTypeTitle => 'Tryb rysowania';

  @override
  String get lineSubtitle => 'Swobodne kreski';

  @override
  String get pixelSubtitle => 'Zabawne kostki';

  @override
  String get backingBeatsTitle => 'Bity w tle';

  @override
  String get clearAll => 'Wyczyść wszystko';

  @override
  String get beatDrumKit => 'Perkusja';

  @override
  String get beatBass => 'Bas';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Warstwy perkusji';

  @override
  String get drumKick => 'Stopa';

  @override
  String get drumSnare => 'Werbel';

  @override
  String get drumClap => 'Klaśnięcie';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat ósemki';

  @override
  String get drumOpenHat => 'Otwarty hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonacja';

  @override
  String get musicalScaleTitle => 'Skala muzyczna';

  @override
  String scaleTooltip(String scale) {
    return 'Skala ($scale)';
  }

  @override
  String get backgroundTitle => 'Tło';

  @override
  String get canvasBackgroundTitle => 'Tło płótna';

  @override
  String get noBackground => 'Brak tła';

  @override
  String get bgTabColor => 'Kolor';

  @override
  String get bgTabGradient => 'Gradient';

  @override
  String get bgTabPhoto => 'Zdjęcie';

  @override
  String get gallery => 'Galeria';

  @override
  String backgroundNumber(int number) {
    return 'Tło #$number';
  }

  @override
  String get opacity => 'Krycie';

  @override
  String get eraser => 'Gumka';

  @override
  String get strokeSizeTitle => 'Grubość kreski';

  @override
  String strokeSizeTooltip(String size) {
    return 'Grubość: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Resetuj';
  }

  @override
  String get exportSheetTitle => 'Eksportuj swoje dzieło.';

  @override
  String get exportSheetSubtitle => 'Wszystko powstaje lokalnie na urządzeniu.';

  @override
  String get exportWavTitle => 'Nagranie audio (WAV)';

  @override
  String get exportWavSubtitle => 'Pełna pętla + wybrzmienie (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Nuty muzyczne (MIDI)';

  @override
  String get exportMidiSubtitle => 'Standardowy plik .mid dla DAW';

  @override
  String get saveDraftTitle => 'Zapisz szkic';

  @override
  String get saveDraftSubtitle => 'Projekt dostępny w zakładce Szkice';

  @override
  String get projectSaved => 'Projekt zapisany';

  @override
  String exportedToLibrary(String format) {
    return 'Wyeksportowano $format do Biblioteki';
  }

  @override
  String get share => 'Udostępnij';

  @override
  String get refreshDrawingTitle => 'Wyczyścić rysunek?';

  @override
  String get refreshDrawingBody =>
      'Ten rysunek zostanie usunięty. Tej operacji nie można cofnąć.';

  @override
  String get keepIt => 'Zachowaj';

  @override
  String get clear => 'Wyczyść';

  @override
  String get exitProjectTitle => 'Wyjść z projektu?';

  @override
  String get exitProjectBody =>
      'Twój projekt zostanie zapisany przed wyjściem.';

  @override
  String get stay => 'Zostań';

  @override
  String get saveAndExit => 'Zapisz i wyjdź';

  @override
  String get instSoftKey => 'Miękkie klawisze';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Ciepły synth';

  @override
  String get instBells => 'Dzwonki';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Flet';

  @override
  String get instStrings => 'Smyczki';

  @override
  String get instChime => 'Kurant';

  @override
  String get instBass => 'Bas';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bas';

  @override
  String get instGuitar => 'Gitara';

  @override
  String get instSaxophone => 'Saksofon';

  @override
  String get brushPen => 'Pióro';

  @override
  String get brushPencil => 'Ołówek';

  @override
  String get brushMarker => 'Marker';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Kropkowany';

  @override
  String get brushPaintbrush => 'Pędzel';

  @override
  String get sizeExtraSmall => 'Bardzo cienki';

  @override
  String get sizeSmall => 'Cienki';

  @override
  String get sizeMedium => 'Średni';

  @override
  String get sizeLarge => 'Gruby';

  @override
  String get sizeExtraLarge => 'Bardzo gruby';

  @override
  String get sizeHuge => 'Ogromny';

  @override
  String get scalePentatonic => 'Pentatonika';

  @override
  String get scaleMajor => 'Durowa';

  @override
  String get scaleMinor => 'Molowa';

  @override
  String get scaleBlues => 'Bluesowa';

  @override
  String get scaleChromatic => 'Chromatyczna';

  @override
  String get scaleMinorPentatonic => 'Pentatonika molowa';

  @override
  String get scaleHarmonicMinor => 'Molowa harmoniczna';

  @override
  String get scaleDorian => 'Dorycka';

  @override
  String get scalePhrygian => 'Frygijska';

  @override
  String get scaleLydian => 'Lidyjska';

  @override
  String get scaleMixolydian => 'Miksolidyjska';

  @override
  String get tplMushroom => 'Grzybkowy Pop';

  @override
  String get tplSaucer => 'Latający Spodek';

  @override
  String get tplSailboat => 'Bryza Żaglówki';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Fale o Zachodzie';

  @override
  String get tplStarryChimes => 'Gwiezdne Dzwonki';

  @override
  String get tplJazzCat => 'Nocny Saksofon';

  @override
  String get tplPixelHeart => 'Pikselowe Serce';

  @override
  String get rateApp => 'Oceń aplikację';

  @override
  String get instMeow => 'Miau';

  @override
  String get instKitty => 'Kotek';

  @override
  String get instPurrBass => 'Mruczący Bas';

  @override
  String get tplMeowCat => 'Kot Miau';

  @override
  String get tplPixelKitty => 'Pikselowy Kotek';
}
