// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Miyav Sesleri';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Kedi çiz, miyav melodisini dinle';

  @override
  String get skip => 'Atla';

  @override
  String get next => 'İleri';

  @override
  String get getStarted => 'Başla';

  @override
  String get onboardingTitle1 => 'Bir melodi çiz';

  @override
  String get onboardingBody1 => 'Her çizgiyi müziğe dönüştür.';

  @override
  String get onboardingFeatureDraw => 'Özgürce çiz';

  @override
  String get onboardingFeatureHear => 'Anında duy';

  @override
  String get onboardingFeatureFun => 'Eğlen';

  @override
  String get onboardingTitle2 => 'Kendi tarzında üret';

  @override
  String get onboardingBody2 => 'Akıcı çizgiler veya eğlenceli pikseller dene.';

  @override
  String get onboardingFeatureSwitch => 'Mod değiştir';

  @override
  String get onboardingTitle3 => 'Kendine göre özelleştir';

  @override
  String get onboardingBody3 => 'Şablon, renkler ve enstrümanlar seç.';

  @override
  String get onboardingFeatureTemplates => 'Şablonlar';

  @override
  String get onboardingFeatureColors => 'Renkler';

  @override
  String get onboardingFeatureInstruments => 'Enstrümanlar';

  @override
  String get tabHome => 'Ana Sayfa';

  @override
  String get tabLibrary => 'Kitaplık';

  @override
  String get tabDrafts => 'Taslaklar';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get startCreating => 'Üretmeye Başla';

  @override
  String get modeLine => 'Çizgi';

  @override
  String get modePixel => 'Piksel';

  @override
  String get sectionTrend => 'Trend';

  @override
  String get sectionFunIdeas => 'Eğlenceli Fikirler';

  @override
  String get newMelodyTitle => 'Yeni melodi';

  @override
  String get newMelodySubtitle => 'İlk çizgin için bir mod ve enstrüman seç';

  @override
  String get startDrawing => 'Çizmeye başla';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterAudioWav => 'Ses (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count öğe';
  }

  @override
  String get noExportsTitle => 'Henüz dışa aktarım yok';

  @override
  String get noExportsBody =>
      'WAV ses veya MIDI notalarını kaydetmek için çizimde Dışa Aktar\'a dokun.';

  @override
  String get noDraftsTitle => 'Kayıtlı taslak yok';

  @override
  String get noDraftsBody =>
      'Ana Sayfa\'dan yeni bir çizim başlat ve istediğin zaman düzenlemek için kaydet.';

  @override
  String get untitledMelody => 'Adsız Melodi';

  @override
  String get sectionGeneral => 'Genel';

  @override
  String get language => 'Dil';

  @override
  String get chooseLanguage => 'Dil seçin';

  @override
  String get systemDefaultLanguage => 'Sistem Varsayılanı';

  @override
  String get apply => 'Uygula';

  @override
  String get sectionSupport => 'Destek';

  @override
  String get shareApp => 'Uygulamayı paylaş';

  @override
  String get shareAppText =>
      'Draw Cat Music: Miyav Sesleri ile kedi çiz ve miyav melodileri yap!';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String appVersion(String version) {
    return 'UYGULAMA SÜRÜMÜ $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature kilidini aç';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '$feature özelliğini kalıcı olarak açmak için $total kısa video izle ($watched/$total tamamlandı).';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total izlendi';
  }

  @override
  String get loadingAd => 'Reklam yükleniyor...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Kısa Video İzle ($watched/$total)';
  }

  @override
  String get notNow => 'Şimdi değil';

  @override
  String get rewardWatchFullVideo =>
      'Kilidi açmak için videonun tamamını izle. Hazır olduğunda tekrar dene.';

  @override
  String get rewardMobileOnly =>
      'Ödüllü reklamlar iOS ve Android cihazlarda kullanılabilir.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Harika! Açmak için $count kısa video kaldı.',
      one: 'Harika! Açmak için sadece 1 kısa video kaldı.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Açmak için $total reklam izle)';
  }

  @override
  String get exportButton => 'Dışa Aktar';

  @override
  String get wobblyLinesOn => 'Hareketli çizgiler: açık';

  @override
  String get wobblyLinesOff => 'Hareketli çizgiler: kapalı';

  @override
  String get gridOn => 'Izgara: açık';

  @override
  String get gridOff => 'Izgara: kapalı';

  @override
  String get drawTypeTitle => 'Çizim Türü';

  @override
  String get lineSubtitle => 'Serbest çizgiler';

  @override
  String get pixelSubtitle => 'Eğlenceli küpler';

  @override
  String get backingBeatsTitle => 'Arka Plan Ritimleri';

  @override
  String get clearAll => 'Tümünü temizle';

  @override
  String get beatDrumKit => 'Davul seti';

  @override
  String get beatBass => 'Bas';

  @override
  String get beatArpeggio => 'Arpej';

  @override
  String get drumLayers => 'Davul Katmanları';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Trampet';

  @override
  String get drumClap => 'Alkış';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat 8\'lik';

  @override
  String get drumOpenHat => 'Açık hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Ton';

  @override
  String get musicalScaleTitle => 'Müzik Gamı';

  @override
  String scaleTooltip(String scale) {
    return 'Gam ($scale)';
  }

  @override
  String get backgroundTitle => 'Arka Plan';

  @override
  String get canvasBackgroundTitle => 'Tuval Arka Planı';

  @override
  String get noBackground => 'Arka plan yok';

  @override
  String get bgTabColor => 'Renk';

  @override
  String get bgTabGradient => 'Gradyan';

  @override
  String get bgTabPhoto => 'Fotoğraf';

  @override
  String get gallery => 'Galeri';

  @override
  String backgroundNumber(int number) {
    return 'Arka Plan #$number';
  }

  @override
  String get opacity => 'Opaklık';

  @override
  String get eraser => 'Silgi';

  @override
  String get strokeSizeTitle => 'Fırça Boyutu';

  @override
  String strokeSizeTooltip(String size) {
    return 'Fırça boyutu: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Sıfırla';
  }

  @override
  String get exportSheetTitle => 'Küçük eserini dışa aktar.';

  @override
  String get exportSheetSubtitle => 'Her şey bu cihazda oluşturulur.';

  @override
  String get exportWavTitle => 'Ses kaydı (WAV)';

  @override
  String get exportWavSubtitle => 'Tek döngü + doğal sönüm (44.1 kHz)';

  @override
  String get exportMidiTitle => 'Müzik notaları (MIDI)';

  @override
  String get exportMidiSubtitle => 'DAW\'lar için standart .mid dosyası';

  @override
  String get saveDraftTitle => 'Taslağı Kaydet';

  @override
  String get saveDraftSubtitle =>
      'Taslaklar sekmesinde tekrar düzenlenebilir proje';

  @override
  String get projectSaved => 'Proje kaydedildi';

  @override
  String exportedToLibrary(String format) {
    return '$format Kitaplığa aktarıldı';
  }

  @override
  String get share => 'Paylaş';

  @override
  String get refreshDrawingTitle => 'Çizim temizlensin mi?';

  @override
  String get refreshDrawingBody =>
      'Bu çizim silinecek. Bu işlem geri alınamaz.';

  @override
  String get keepIt => 'Kalsın';

  @override
  String get clear => 'Temizle';

  @override
  String get exitProjectTitle => 'Projeden çık';

  @override
  String get exitProjectBody =>
      'Bu ekrandan çıkmadan önce projen kaydedilecek.';

  @override
  String get stay => 'Kal';

  @override
  String get saveAndExit => 'Kaydet ve Çık';

  @override
  String get instSoftKey => 'Yumuşak Piyano';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Sıcak Synth';

  @override
  String get instBells => 'Çanlar';

  @override
  String get instPluck => 'Pluck';

  @override
  String get instFlute => 'Flüt';

  @override
  String get instStrings => 'Yaylılar';

  @override
  String get instChime => 'Zil';

  @override
  String get instBass => 'Bas';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bas';

  @override
  String get instGuitar => 'Gitar';

  @override
  String get instSaxophone => 'Saksafon';

  @override
  String get brushPen => 'Dolma Kalem';

  @override
  String get brushPencil => 'Kurşun Kalem';

  @override
  String get brushMarker => 'Keçeli Kalem';

  @override
  String get brushSpray => 'Sprey';

  @override
  String get brushDotted => 'Noktalı';

  @override
  String get brushPaintbrush => 'Boya Fırçası';

  @override
  String get sizeExtraSmall => 'Çok ince';

  @override
  String get sizeSmall => 'İnce';

  @override
  String get sizeMedium => 'Orta';

  @override
  String get sizeLarge => 'Kalın';

  @override
  String get sizeExtraLarge => 'Çok kalın';

  @override
  String get sizeHuge => 'Dev';

  @override
  String get scalePentatonic => 'Pentatonik';

  @override
  String get scaleMajor => 'Majör';

  @override
  String get scaleMinor => 'Minör';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Kromatik';

  @override
  String get scaleMinorPentatonic => 'Minör Pentatonik';

  @override
  String get scaleHarmonicMinor => 'Harmonik Minör';

  @override
  String get scaleDorian => 'Dorian';

  @override
  String get scalePhrygian => 'Frigyen';

  @override
  String get scaleLydian => 'Lidyen';

  @override
  String get scaleMixolydian => 'Miksolidyen';

  @override
  String get tplMushroom => 'Mantar Pop';

  @override
  String get tplSaucer => 'Uçan Daire';

  @override
  String get tplSailboat => 'Yelkenli Esintisi';

  @override
  String get tplPixelArcade => '8-Bit Arcade';

  @override
  String get tplSunsetWaves => 'Gün Batımı Dalgaları';

  @override
  String get tplStarryChimes => 'Yıldızlı Çanlar';

  @override
  String get tplJazzCat => 'Gece Yarısı Saks';

  @override
  String get tplPixelHeart => 'Piksel Kalp Atışı';

  @override
  String get rateApp => 'Uygulamayı oyla';

  @override
  String get instMeow => 'Miyav';

  @override
  String get instKitty => 'Yavru Kedi';

  @override
  String get instPurrBass => 'Mırıl Bas';

  @override
  String get tplMeowCat => 'Miyav Kedi';

  @override
  String get tplPixelKitty => 'Piksel Kedi';
}
