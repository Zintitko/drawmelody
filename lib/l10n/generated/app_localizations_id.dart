// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Suara Meong';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Gambar kucing, dengar melodi meong';

  @override
  String get skip => 'Lewati';

  @override
  String get next => 'Lanjut';

  @override
  String get getStarted => 'Mulai';

  @override
  String get onboardingTitle1 => 'Gambar melodi';

  @override
  String get onboardingBody1 => 'Ubah setiap goresan menjadi musik.';

  @override
  String get onboardingFeatureDraw => 'Gambar bebas';

  @override
  String get onboardingFeatureHear => 'Dengar langsung';

  @override
  String get onboardingFeatureFun => 'Bersenang-senang';

  @override
  String get onboardingTitle2 => 'Ciptakan gayamu';

  @override
  String get onboardingBody2 => 'Coba garis mengalir atau piksel seru.';

  @override
  String get onboardingFeatureSwitch => 'Ganti mode';

  @override
  String get onboardingTitle3 => 'Jadikan milikmu';

  @override
  String get onboardingBody3 => 'Pilih templat, warna, dan alat musik.';

  @override
  String get onboardingFeatureTemplates => 'Templat';

  @override
  String get onboardingFeatureColors => 'Warna';

  @override
  String get onboardingFeatureInstruments => 'Alat musik';

  @override
  String get tabHome => 'Beranda';

  @override
  String get tabLibrary => 'Pustaka';

  @override
  String get tabDrafts => 'Draf';

  @override
  String get tabSettings => 'Pengaturan';

  @override
  String get startCreating => 'Mulai Berkarya';

  @override
  String get modeLine => 'Garis';

  @override
  String get modePixel => 'Piksel';

  @override
  String get sectionTrend => 'Tren';

  @override
  String get sectionFunIdeas => 'Ide Seru';

  @override
  String get newMelodyTitle => 'Melodi baru';

  @override
  String get newMelodySubtitle =>
      'Pilih mode dan alat musik untuk goresan pertamamu';

  @override
  String get startDrawing => 'Mulai menggambar';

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
  String get noExportsTitle => 'Belum ada ekspor';

  @override
  String get noExportsBody =>
      'Ketuk Ekspor di gambar mana saja untuk menyimpan audio WAV atau not MIDI.';

  @override
  String get noDraftsTitle => 'Belum ada draf tersimpan';

  @override
  String get noDraftsBody =>
      'Mulai gambar baru dari Beranda lalu simpan untuk dilanjutkan kapan saja.';

  @override
  String get untitledMelody => 'Melodi Tanpa Judul';

  @override
  String get sectionGeneral => 'Umum';

  @override
  String get language => 'Bahasa';

  @override
  String get chooseLanguage => 'Pilih bahasa';

  @override
  String get systemDefaultLanguage => 'Bawaan Sistem';

  @override
  String get apply => 'Terapkan';

  @override
  String get sectionSupport => 'Dukungan';

  @override
  String get shareApp => 'Bagikan aplikasi';

  @override
  String get shareAppText =>
      'Gambar kucing & buat lagu meong lucu dengan Draw Cat Music: Suara Meong!';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String appVersion(String version) {
    return 'VERSI APLIKASI $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Buka $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Tonton $total video singkat ($watched/$total selesai) untuk membuka $feature selamanya.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total ditonton';
  }

  @override
  String get loadingAd => 'Memuat iklan...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Tonton Video Singkat ($watched/$total)';
  }

  @override
  String get notNow => 'Nanti saja';

  @override
  String get rewardWatchFullVideo =>
      'Tonton video sampai selesai agar terhitung. Coba lagi saat siap.';

  @override
  String get rewardMobileOnly =>
      'Iklan berhadiah tersedia di perangkat iOS dan Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hebat! Tinggal $count video singkat lagi untuk membuka.',
      one: 'Hebat! Tinggal 1 video singkat lagi untuk membuka.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Tonton $total iklan untuk membuka)';
  }

  @override
  String get exportButton => 'Ekspor';

  @override
  String get wobblyLinesOn => 'Garis bergoyang: aktif';

  @override
  String get wobblyLinesOff => 'Garis bergoyang: nonaktif';

  @override
  String get gridOn => 'Kisi: aktif';

  @override
  String get gridOff => 'Kisi: nonaktif';

  @override
  String get drawTypeTitle => 'Jenis Gambar';

  @override
  String get lineSubtitle => 'Goresan bebas';

  @override
  String get pixelSubtitle => 'Kotak seru';

  @override
  String get backingBeatsTitle => 'Ketukan Latar';

  @override
  String get clearAll => 'Hapus semua';

  @override
  String get beatDrumKit => 'Drum kit';

  @override
  String get beatBass => 'Bass';

  @override
  String get beatArpeggio => 'Arpeggio';

  @override
  String get drumLayers => 'Lapisan Drum';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Clap';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat 1/8';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Kunci Nada';

  @override
  String get musicalScaleTitle => 'Tangga Nada';

  @override
  String scaleTooltip(String scale) {
    return 'Tangga Nada ($scale)';
  }

  @override
  String get backgroundTitle => 'Latar Belakang';

  @override
  String get canvasBackgroundTitle => 'Latar Kanvas';

  @override
  String get noBackground => 'Tanpa latar';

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
  String get opacity => 'Opasitas';

  @override
  String get eraser => 'Penghapus';

  @override
  String get strokeSizeTitle => 'Ukuran Goresan';

  @override
  String strokeSizeTooltip(String size) {
    return 'Ukuran goresan: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Reset';
  }

  @override
  String get exportSheetTitle => 'Ekspor karyamu.';

  @override
  String get exportSheetSubtitle => 'Semua diproses langsung di perangkat ini.';

  @override
  String get exportWavTitle => 'Rekaman audio (WAV)';

  @override
  String get exportWavSubtitle => 'Satu loop penuh (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Not musik (MIDI)';

  @override
  String get exportMidiSubtitle => 'File .mid standar untuk DAW';

  @override
  String get saveDraftTitle => 'Simpan Draf';

  @override
  String get saveDraftSubtitle => 'Proyek dapat diedit ulang di tab Draf';

  @override
  String get projectSaved => 'Proyek disimpan';

  @override
  String exportedToLibrary(String format) {
    return '$format diekspor ke Pustaka';
  }

  @override
  String get share => 'Bagikan';

  @override
  String get refreshDrawingTitle => 'Bersihkan Gambar?';

  @override
  String get refreshDrawingBody =>
      'Hapus gambar ini. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get keepIt => 'Simpan';

  @override
  String get clear => 'Hapus';

  @override
  String get exitProjectTitle => 'Keluar dari proyek';

  @override
  String get exitProjectBody =>
      'Proyekmu akan disimpan sebelum meninggalkan layar ini.';

  @override
  String get stay => 'Tetap di sini';

  @override
  String get saveAndExit => 'Simpan & Keluar';

  @override
  String get instSoftKey => 'Soft Key';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synth Hangat';

  @override
  String get instBells => 'Lonceng';

  @override
  String get instPluck => 'Petik';

  @override
  String get instFlute => 'Seruling';

  @override
  String get instStrings => 'Gesek';

  @override
  String get instChime => 'Dentingan';

  @override
  String get instBass => 'Bass';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Synth Bass';

  @override
  String get instGuitar => 'Gitar';

  @override
  String get instSaxophone => 'Saksofon';

  @override
  String get brushPen => 'Pena';

  @override
  String get brushPencil => 'Pensil';

  @override
  String get brushMarker => 'Spidol';

  @override
  String get brushSpray => 'Semprot';

  @override
  String get brushDotted => 'Titik-titik';

  @override
  String get brushPaintbrush => 'Kuas';

  @override
  String get sizeExtraSmall => 'Sangat kecil';

  @override
  String get sizeSmall => 'Kecil';

  @override
  String get sizeMedium => 'Sedang';

  @override
  String get sizeLarge => 'Besar';

  @override
  String get sizeExtraLarge => 'Sangat besar';

  @override
  String get sizeHuge => 'Jumbo';

  @override
  String get scalePentatonic => 'Pentatonis';

  @override
  String get scaleMajor => 'Mayor';

  @override
  String get scaleMinor => 'Minor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Kromatis';

  @override
  String get scaleMinorPentatonic => 'Pentatonis Minor';

  @override
  String get scaleHarmonicMinor => 'Minor Harmonis';

  @override
  String get scaleDorian => 'Dorian';

  @override
  String get scalePhrygian => 'Frigia';

  @override
  String get scaleLydian => 'Lidia';

  @override
  String get scaleMixolydian => 'Miksolidia';

  @override
  String get tplMushroom => 'Jamur Pop';

  @override
  String get tplSaucer => 'Piring Terbang';

  @override
  String get tplSailboat => 'Angin Perahu';

  @override
  String get tplPixelArcade => 'Arkade 8-Bit';

  @override
  String get tplSunsetWaves => 'Ombak Senja';

  @override
  String get tplStarryChimes => 'Lonceng Bintang';

  @override
  String get tplJazzCat => 'Saksofon Tengah Malam';

  @override
  String get tplPixelHeart => 'Detak Piksel';

  @override
  String get rateApp => 'Beri Rating Aplikasi';

  @override
  String get instMeow => 'Meong';

  @override
  String get instKitty => 'Anak Kucing';

  @override
  String get instPurrBass => 'Bass Dengkuran';

  @override
  String get tplMeowCat => 'Kucing Meong';

  @override
  String get tplPixelKitty => 'Kucing Piksel';
}
