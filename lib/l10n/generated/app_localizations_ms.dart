// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Bunyi Miaw';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Lukis kucing, dengar melodi miaw';

  @override
  String get skip => 'Langkau';

  @override
  String get next => 'Seterusnya';

  @override
  String get getStarted => 'Mula Sekarang';

  @override
  String get onboardingTitle1 => 'Lukis melodi';

  @override
  String get onboardingBody1 => 'Tukarkan setiap garisan menjadi bunyi.';

  @override
  String get onboardingFeatureDraw => 'Lukis bebas';

  @override
  String get onboardingFeatureHear => 'Dengar segera';

  @override
  String get onboardingFeatureFun => 'Seronok';

  @override
  String get onboardingTitle2 => 'Cipta cara anda';

  @override
  String get onboardingBody2 => 'Cuba garisan lancar atau piksel ceria.';

  @override
  String get onboardingFeatureSwitch => 'Tukar mod';

  @override
  String get onboardingTitle3 => 'Jadikan milik anda';

  @override
  String get onboardingBody3 => 'Pilih templat, warna dan alat muzik.';

  @override
  String get onboardingFeatureTemplates => 'Templat';

  @override
  String get onboardingFeatureColors => 'Warna';

  @override
  String get onboardingFeatureInstruments => 'Alat Muzik';

  @override
  String get tabHome => 'Utama';

  @override
  String get tabLibrary => 'Pustaka';

  @override
  String get tabDrafts => 'Draf';

  @override
  String get tabSettings => 'Tetapan';

  @override
  String get startCreating => 'Mula Mencipta';

  @override
  String get modeLine => 'Garisan';

  @override
  String get modePixel => 'Piksel';

  @override
  String get sectionTrend => 'Popular';

  @override
  String get sectionFunIdeas => 'Idea Menarik';

  @override
  String get newMelodyTitle => 'Melodi baharu';

  @override
  String get newMelodySubtitle =>
      'Pilih mod dan alat muzik untuk garisan pertama anda';

  @override
  String get startDrawing => 'Mula melukis';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Semua';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count item';
  }

  @override
  String get noExportsTitle => 'Tiada eksport lagi';

  @override
  String get noExportsBody =>
      'Ketik Eksport dalam lukisan untuk simpan audio WAV atau nota MIDI.';

  @override
  String get noDraftsTitle => 'Tiada draf disimpan';

  @override
  String get noDraftsBody =>
      'Mulakan lukisan baharu dari Utama dan simpan untuk sunting bila-bila masa.';

  @override
  String get untitledMelody => 'Melodi Tanpa Tajuk';

  @override
  String get sectionGeneral => 'Umum';

  @override
  String get language => 'Bahasa';

  @override
  String get chooseLanguage => 'Pilih bahasa';

  @override
  String get systemDefaultLanguage => 'Lalai Sistem';

  @override
  String get apply => 'Guna';

  @override
  String get sectionSupport => 'Sokongan';

  @override
  String get shareApp => 'Kongsi aplikasi';

  @override
  String get shareAppText =>
      'Lukis kucing dan cipta lagu miaw comel dengan Draw Cat Music: Bunyi Miaw!';

  @override
  String get privacyPolicy => 'Dasar Privasi';

  @override
  String appVersion(String version) {
    return 'VERSI APLIKASI $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Buka kunci $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Tonton $total video pendek ($watched/$total selesai) untuk membuka $feature selama-lamanya.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total ditonton';
  }

  @override
  String get loadingAd => 'Memuatkan iklan...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Tonton Video Pendek ($watched/$total)';
  }

  @override
  String get notNow => 'Bukan sekarang';

  @override
  String get rewardWatchFullVideo =>
      'Tonton keseluruhan video untuk dikira. Cuba lagi apabila bersedia.';

  @override
  String get rewardMobileOnly =>
      'Iklan ganjaran tersedia pada peranti iOS dan Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hebat! Tinggal $count video pendek lagi untuk buka kunci.',
      one: 'Hebat! Tinggal 1 video pendek lagi untuk buka kunci.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Tonton $total iklan untuk buka kunci)';
  }

  @override
  String get exportButton => 'Eksport';

  @override
  String get wobblyLinesOn => 'Garisan bergoyang: hidup';

  @override
  String get wobblyLinesOff => 'Garisan bergoyang: mati';

  @override
  String get gridOn => 'Grid: hidup';

  @override
  String get gridOff => 'Grid: mati';

  @override
  String get drawTypeTitle => 'Jenis Lukisan';

  @override
  String get lineSubtitle => 'Garisan bebas';

  @override
  String get pixelSubtitle => 'Kiub ceria';

  @override
  String get backingBeatsTitle => 'Rentak Latar';

  @override
  String get clearAll => 'Padam semua';

  @override
  String get beatDrumKit => 'Set dram';

  @override
  String get beatBass => 'Bes';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Lapisan Dram';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Tepuk';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat 1/8';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Kunci';

  @override
  String get musicalScaleTitle => 'Skala Muzik';

  @override
  String scaleTooltip(String scale) {
    return 'Skala ($scale)';
  }

  @override
  String get backgroundTitle => 'Latar Belakang';

  @override
  String get canvasBackgroundTitle => 'Latar Kanvas';

  @override
  String get noBackground => 'Tiada latar';

  @override
  String get bgTabColor => 'Warna';

  @override
  String get bgTabGradient => 'Gradien';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galeri';

  @override
  String backgroundNumber(int number) {
    return 'Latar #$number';
  }

  @override
  String get opacity => 'Kelegapan';

  @override
  String get eraser => 'Pemadam';

  @override
  String get strokeSizeTitle => 'Saiz Garisan';

  @override
  String strokeSizeTooltip(String size) {
    return 'Saiz garisan: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Set semula';
  }

  @override
  String get exportSheetTitle => 'Eksport ciptaan anda.';

  @override
  String get exportSheetSubtitle => 'Semuanya dicipta pada peranti ini.';

  @override
  String get exportWavTitle => 'Rakaman audio (WAV)';

  @override
  String get exportWavSubtitle => 'Satu gelung penuh (44.1 kHz)';

  @override
  String get exportMidiTitle => 'Nota muzik (MIDI)';

  @override
  String get exportMidiSubtitle => 'Fail .mid standard untuk DAW';

  @override
  String get saveDraftTitle => 'Simpan Draf';

  @override
  String get saveDraftSubtitle => 'Projek boleh disunting dalam tab Draf';

  @override
  String get projectSaved => 'Projek disimpan';

  @override
  String exportedToLibrary(String format) {
    return '$format dieksport ke Pustaka';
  }

  @override
  String get share => 'Kongsi';

  @override
  String get refreshDrawingTitle => 'Kosongkan Lukisan?';

  @override
  String get refreshDrawingBody =>
      'Padam lukisan ini. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get keepIt => 'Simpan';

  @override
  String get clear => 'Padam';

  @override
  String get exitProjectTitle => 'Keluar projek';

  @override
  String get exitProjectBody =>
      'Projek anda akan disimpan sebelum keluar dari skrin ini.';

  @override
  String get stay => 'Kekal';

  @override
  String get saveAndExit => 'Simpan & Keluar';

  @override
  String get instSoftKey => 'Kunci Lembut';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synth Hangat';

  @override
  String get instBells => 'Loceng';

  @override
  String get instPluck => 'Petikan';

  @override
  String get instFlute => 'Seruling';

  @override
  String get instStrings => 'Bertali';

  @override
  String get instChime => 'Gemerincing';

  @override
  String get instBass => 'Bes';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bes';

  @override
  String get instGuitar => 'Gitar';

  @override
  String get instSaxophone => 'Saksofon';

  @override
  String get brushPen => 'Pen';

  @override
  String get brushPencil => 'Pensel';

  @override
  String get brushMarker => 'Penanda';

  @override
  String get brushSpray => 'Semburan';

  @override
  String get brushDotted => 'Bertitik';

  @override
  String get brushPaintbrush => 'Berus Cat';

  @override
  String get sizeExtraSmall => 'Sangat kecil';

  @override
  String get sizeSmall => 'Kecil';

  @override
  String get sizeMedium => 'Sederhana';

  @override
  String get sizeLarge => 'Besar';

  @override
  String get sizeExtraLarge => 'Sangat besar';

  @override
  String get sizeHuge => 'Gergasi';

  @override
  String get scalePentatonic => 'Pentatonik';

  @override
  String get scaleMajor => 'Major';

  @override
  String get scaleMinor => 'Minor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Kromatik';

  @override
  String get scaleMinorPentatonic => 'Pentatonik Minor';

  @override
  String get scaleHarmonicMinor => 'Minor Harmonik';

  @override
  String get scaleDorian => 'Dorian';

  @override
  String get scalePhrygian => 'Frigia';

  @override
  String get scaleLydian => 'Lidia';

  @override
  String get scaleMixolydian => 'Miksolidia';

  @override
  String get tplMushroom => 'Cendawan Pop';

  @override
  String get tplSaucer => 'Piring Terbang';

  @override
  String get tplSailboat => 'Bayu Perahu';

  @override
  String get tplPixelArcade => 'Arked 8-Bit';

  @override
  String get tplSunsetWaves => 'Ombak Senja';

  @override
  String get tplStarryChimes => 'Loceng Bintang';

  @override
  String get tplJazzCat => 'Saksofon Tengah Malam';

  @override
  String get tplPixelHeart => 'Degupan Piksel';

  @override
  String get rateApp => 'Nilai aplikasi';

  @override
  String get instMeow => 'Miaw';

  @override
  String get instKitty => 'Anak Kucing';

  @override
  String get instPurrBass => 'Bes Dengkur';

  @override
  String get tplMeowCat => 'Kucing Miaw';

  @override
  String get tplPixelKitty => 'Kucing Piksel';
}
