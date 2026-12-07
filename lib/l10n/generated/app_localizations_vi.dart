// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Tiếng Mèo Kêu';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Vẽ mèo xinh, nghe nhạc meo meo';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get next => 'Tiếp theo';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get onboardingTitle1 => 'Vẽ một giai điệu';

  @override
  String get onboardingBody1 => 'Biến mọi nét vẽ thành âm thanh.';

  @override
  String get onboardingFeatureDraw => 'Vẽ tự do';

  @override
  String get onboardingFeatureHear => 'Nghe ngay';

  @override
  String get onboardingFeatureFun => 'Thật vui';

  @override
  String get onboardingTitle2 => 'Sáng tạo theo cách bạn';

  @override
  String get onboardingBody2 => 'Thử nét vẽ mềm mại hoặc pixel vui nhộn.';

  @override
  String get onboardingFeatureSwitch => 'Đổi chế độ';

  @override
  String get onboardingTitle3 => 'Tạo dấu ấn riêng';

  @override
  String get onboardingBody3 => 'Chọn mẫu, màu sắc và nhạc cụ yêu thích.';

  @override
  String get onboardingFeatureTemplates => 'Mẫu sẵn';

  @override
  String get onboardingFeatureColors => 'Màu sắc';

  @override
  String get onboardingFeatureInstruments => 'Nhạc cụ';

  @override
  String get tabHome => 'Trang chủ';

  @override
  String get tabLibrary => 'Thư viện';

  @override
  String get tabDrafts => 'Bản nháp';

  @override
  String get tabSettings => 'Cài đặt';

  @override
  String get startCreating => 'Bắt đầu sáng tạo';

  @override
  String get modeLine => 'Nét vẽ';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Thịnh hành';

  @override
  String get sectionFunIdeas => 'Ý tưởng vui';

  @override
  String get newMelodyTitle => 'Giai điệu mới';

  @override
  String get newMelodySubtitle => 'Chọn chế độ và nhạc cụ cho nét vẽ đầu tiên';

  @override
  String get startDrawing => 'Bắt đầu vẽ';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Tất cả';

  @override
  String get filterAudioWav => 'Âm thanh (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count mục';
  }

  @override
  String get noExportsTitle => 'Chưa có tệp xuất';

  @override
  String get noExportsBody =>
      'Nhấn Xuất trong bản vẽ bất kỳ để lưu âm thanh WAV hoặc nốt MIDI.';

  @override
  String get noDraftsTitle => 'Chưa có bản nháp nào';

  @override
  String get noDraftsBody =>
      'Bắt đầu vẽ mới từ Trang chủ và lưu lại để chỉnh sửa bất cứ lúc nào.';

  @override
  String get untitledMelody => 'Giai điệu chưa đặt tên';

  @override
  String get sectionGeneral => 'Chung';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get chooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get systemDefaultLanguage => 'Mặc định hệ thống';

  @override
  String get apply => 'Áp dụng';

  @override
  String get sectionSupport => 'Hỗ trợ';

  @override
  String get shareApp => 'Chia sẻ ứng dụng';

  @override
  String get shareAppText =>
      'Vẽ mèo xinh và tạo giai điệu meo meo cực vui với Draw Cat Music!';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String appVersion(String version) {
    return 'PHIÊN BẢN $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Mở khóa $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Xem $total video ngắn ($watched/$total đã xem) để mở khóa $feature vĩnh viễn.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'Đã xem $watched / $total';
  }

  @override
  String get loadingAd => 'Đang tải quảng cáo...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Xem video ngắn ($watched/$total)';
  }

  @override
  String get notNow => 'Để sau';

  @override
  String get rewardWatchFullVideo =>
      'Hãy xem hết video để được tính lượt mở khóa. Thử lại khi sẵn sàng.';

  @override
  String get rewardMobileOnly =>
      'Quảng cáo có thưởng chỉ khả dụng trên iOS và Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tuyệt vời! Còn $count video ngắn nữa để mở khóa.',
      one: 'Tuyệt vời! Còn 1 video ngắn nữa để mở khóa.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Xem $total quảng cáo để mở khóa)';
  }

  @override
  String get exportButton => 'Xuất';

  @override
  String get wobblyLinesOn => 'Nét rung động: bật';

  @override
  String get wobblyLinesOff => 'Nét rung động: tắt';

  @override
  String get gridOn => 'Lưới: bật';

  @override
  String get gridOff => 'Lưới: tắt';

  @override
  String get drawTypeTitle => 'Kiểu vẽ';

  @override
  String get lineSubtitle => 'Nét vẽ tự do';

  @override
  String get pixelSubtitle => 'Ô vuông vui nhộn';

  @override
  String get backingBeatsTitle => 'Nhịp đệm';

  @override
  String get clearAll => 'Xóa tất cả';

  @override
  String get beatDrumKit => 'Bộ trống';

  @override
  String get beatBass => 'Bass';

  @override
  String get beatArpeggio => 'Rải hợp âm';

  @override
  String get drumLayers => 'Lớp trống';

  @override
  String get drumKick => 'Kick';

  @override
  String get drumSnare => 'Snare';

  @override
  String get drumClap => 'Vỗ tay';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat móc đơn';

  @override
  String get drumOpenHat => 'Open hat';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Giọng';

  @override
  String get musicalScaleTitle => 'Âm giai';

  @override
  String scaleTooltip(String scale) {
    return 'Âm giai ($scale)';
  }

  @override
  String get backgroundTitle => 'Hình nền';

  @override
  String get canvasBackgroundTitle => 'Nền khung vẽ';

  @override
  String get noBackground => 'Không nền';

  @override
  String get bgTabColor => 'Màu';

  @override
  String get bgTabGradient => 'Chuyển màu';

  @override
  String get bgTabPhoto => 'Ảnh';

  @override
  String get gallery => 'Thư viện ảnh';

  @override
  String backgroundNumber(int number) {
    return 'Hình nền #$number';
  }

  @override
  String get opacity => 'Độ mờ';

  @override
  String get eraser => 'Tẩy';

  @override
  String get strokeSizeTitle => 'Cỡ nét';

  @override
  String strokeSizeTooltip(String size) {
    return 'Cỡ nét: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Đặt lại';
  }

  @override
  String get exportSheetTitle => 'Xuất tác phẩm của bạn.';

  @override
  String get exportSheetSubtitle => 'Mọi thứ được tạo ngay trên thiết bị này.';

  @override
  String get exportWavTitle => 'Bản ghi âm (WAV)';

  @override
  String get exportWavSubtitle => 'Một vòng lặp chuẩn (44.1 kHz)';

  @override
  String get exportMidiTitle => 'Nốt nhạc (MIDI)';

  @override
  String get exportMidiSubtitle => 'Tệp .mid tiêu chuẩn cho DAW';

  @override
  String get saveDraftTitle => 'Lưu bản nháp';

  @override
  String get saveDraftSubtitle => 'Dự án lưu trong tab Bản nháp';

  @override
  String get projectSaved => 'Đã lưu dự án';

  @override
  String exportedToLibrary(String format) {
    return 'Đã xuất $format vào Thư viện';
  }

  @override
  String get share => 'Chia sẻ';

  @override
  String get refreshDrawingTitle => 'Làm mới bản vẽ?';

  @override
  String get refreshDrawingBody =>
      'Xóa toàn bộ bản vẽ này. Hành động này không thể hoàn tác.';

  @override
  String get keepIt => 'Giữ lại';

  @override
  String get clear => 'Xóa';

  @override
  String get exitProjectTitle => 'Thoát dự án';

  @override
  String get exitProjectBody =>
      'Dự án của bạn sẽ được lưu trước khi rời màn hình.';

  @override
  String get stay => 'Ở lại';

  @override
  String get saveAndExit => 'Lưu & Thoát';

  @override
  String get instSoftKey => 'Phím êm';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synth ấm';

  @override
  String get instBells => 'Chuông';

  @override
  String get instPluck => 'Gảy dây';

  @override
  String get instFlute => 'Sáo';

  @override
  String get instStrings => 'Đàn dây';

  @override
  String get instChime => 'Chuông gió';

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
  String get brushPen => 'Bút mực';

  @override
  String get brushPencil => 'Bút chì';

  @override
  String get brushMarker => 'Bút dạ';

  @override
  String get brushSpray => 'Bình xịt';

  @override
  String get brushDotted => 'Nét chấm';

  @override
  String get brushPaintbrush => 'Cọ vẽ';

  @override
  String get sizeExtraSmall => 'Rất nhỏ';

  @override
  String get sizeSmall => 'Nhỏ';

  @override
  String get sizeMedium => 'Vừa';

  @override
  String get sizeLarge => 'Lớn';

  @override
  String get sizeExtraLarge => 'Rất lớn';

  @override
  String get sizeHuge => 'Khổng lồ';

  @override
  String get scalePentatonic => 'Ngũ cung';

  @override
  String get scaleMajor => 'Trưởng';

  @override
  String get scaleMinor => 'Thứ';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Bán âm';

  @override
  String get scaleMinorPentatonic => 'Ngũ cung thứ';

  @override
  String get scaleHarmonicMinor => 'Thứ hòa âm';

  @override
  String get scaleDorian => 'Dorian';

  @override
  String get scalePhrygian => 'Phrygian';

  @override
  String get scaleLydian => 'Lydian';

  @override
  String get scaleMixolydian => 'Mixolydian';

  @override
  String get tplMushroom => 'Nấm Pop';

  @override
  String get tplSaucer => 'Đĩa Bay';

  @override
  String get tplSailboat => 'Gió Thuyền Buồm';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Sóng Hoàng Hôn';

  @override
  String get tplStarryChimes => 'Chuông Sao Đêm';

  @override
  String get tplJazzCat => 'Sax Nửa Đêm';

  @override
  String get tplPixelHeart => 'Nhịp Tim Pixel';

  @override
  String get rateApp => 'Đánh giá ứng dụng';

  @override
  String get instMeow => 'Meo Meo';

  @override
  String get instKitty => 'Mèo Con';

  @override
  String get instPurrBass => 'Bass Gừ Gừ';

  @override
  String get tplMeowCat => 'Mèo Meo Meo';

  @override
  String get tplPixelKitty => 'Mèo Pixel';
}
