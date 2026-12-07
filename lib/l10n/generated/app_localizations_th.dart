// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: เสียงแมวเหมียว';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'วาดรูปแมว ฟังเมโลดี้เสียงเหมียว';

  @override
  String get skip => 'ข้าม';

  @override
  String get next => 'ถัดไป';

  @override
  String get getStarted => 'เริ่มต้นเลย';

  @override
  String get onboardingTitle1 => 'วาดเมโลดี้';

  @override
  String get onboardingBody1 => 'เปลี่ยนทุกเส้นวาดให้เป็นเสียงดนตรี';

  @override
  String get onboardingFeatureDraw => 'วาดอิสระ';

  @override
  String get onboardingFeatureHear => 'ฟังทันที';

  @override
  String get onboardingFeatureFun => 'สนุกได้ทุกเวลา';

  @override
  String get onboardingTitle2 => 'สร้างในสไตล์คุณ';

  @override
  String get onboardingBody2 => 'ลองเส้นพลิ้วไหวหรือพิกเซลสุดสนุก';

  @override
  String get onboardingFeatureSwitch => 'สลับโหมด';

  @override
  String get onboardingTitle3 => 'แต่งให้เป็นตัวคุณ';

  @override
  String get onboardingBody3 => 'เลือกเทมเพลต สี และเครื่องดนตรี';

  @override
  String get onboardingFeatureTemplates => 'เทมเพลต';

  @override
  String get onboardingFeatureColors => 'สีสัน';

  @override
  String get onboardingFeatureInstruments => 'เครื่องดนตรี';

  @override
  String get tabHome => 'หน้าแรก';

  @override
  String get tabLibrary => 'คลังเพลง';

  @override
  String get tabDrafts => 'แบบร่าง';

  @override
  String get tabSettings => 'ตั้งค่า';

  @override
  String get startCreating => 'เริ่มสร้างสรรค์';

  @override
  String get modeLine => 'เส้น';

  @override
  String get modePixel => 'พิกเซล';

  @override
  String get sectionTrend => 'ยอดนิยม';

  @override
  String get sectionFunIdeas => 'ไอเดียสนุกๆ';

  @override
  String get newMelodyTitle => 'เมโลดี้ใหม่';

  @override
  String get newMelodySubtitle => 'เลือกโหมดและเครื่องดนตรีสำหรับเส้นแรกของคุณ';

  @override
  String get startDrawing => 'เริ่มวาด';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get filterAudioWav => 'เสียง (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count รายการ';
  }

  @override
  String get noExportsTitle => 'ยังไม่มีไฟล์ที่ส่งออก';

  @override
  String get noExportsBody =>
      'แตะส่งออกในภาพวาดใดก็ได้เพื่อบันทึกเสียง WAV หรือโน้ต MIDI';

  @override
  String get noDraftsTitle => 'ยังไม่มีแบบร่างที่บันทึก';

  @override
  String get noDraftsBody =>
      'เริ่มวาดใหม่จากหน้าแรกแล้วบันทึกไว้แก้ไขต่อได้ทุกเมื่อ';

  @override
  String get untitledMelody => 'เมโลดี้ไม่มีชื่อ';

  @override
  String get sectionGeneral => 'ทั่วไป';

  @override
  String get language => 'ภาษา';

  @override
  String get chooseLanguage => 'เลือกภาษา';

  @override
  String get systemDefaultLanguage => 'ตามระบบ';

  @override
  String get apply => 'ใช้งาน';

  @override
  String get sectionSupport => 'ช่วยเหลือ';

  @override
  String get shareApp => 'แชร์แอป';

  @override
  String get shareAppText =>
      'วาดรูปแมวแล้วฟังเพลงเหมียวสุดน่ารักด้วย Draw Cat Music!';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String appVersion(String version) {
    return 'เวอร์ชันแอป $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'ปลดล็อก $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'ดูวิดีโอสั้น $total ครั้ง (ดูแล้ว $watched/$total) เพื่อปลดล็อก $feature ถาวร';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'ดูแล้ว $watched / $total';
  }

  @override
  String get loadingAd => 'กำลังโหลดโฆษณา...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'ดูวิดีโอสั้น ($watched/$total)';
  }

  @override
  String get notNow => 'ไว้ทีหลัง';

  @override
  String get rewardWatchFullVideo =>
      'กรุณาดูวิดีโอให้จบเพื่อนับสิทธิ์ปลดล็อก ลองใหม่อีกครั้งเมื่อพร้อม';

  @override
  String get rewardMobileOnly =>
      'โฆษณารับรางวัลใช้งานได้บนอุปกรณ์ iOS และ Android';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เยี่ยม! เหลือวิดีโอสั้นอีก $count ครั้งเพื่อปลดล็อก',
      one: 'เยี่ยม! เหลือวิดีโอสั้นอีกแค่ 1 ครั้งเพื่อปลดล็อก',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (ดูโฆษณา $total ครั้งเพื่อปลดล็อก)';
  }

  @override
  String get exportButton => 'ส่งออก';

  @override
  String get wobblyLinesOn => 'เส้นดุ๊กดิ๊ก: เปิด';

  @override
  String get wobblyLinesOff => 'เส้นดุ๊กดิ๊ก: ปิด';

  @override
  String get gridOn => 'เส้นกริด: เปิด';

  @override
  String get gridOff => 'เส้นกริด: ปิด';

  @override
  String get drawTypeTitle => 'รูปแบบการวาด';

  @override
  String get lineSubtitle => 'วาดเส้นอิสระ';

  @override
  String get pixelSubtitle => 'บล็อกพิกเซลสนุกๆ';

  @override
  String get backingBeatsTitle => 'จังหวะประกอบ';

  @override
  String get clearAll => 'ล้างทั้งหมด';

  @override
  String get beatDrumKit => 'ชุดกลอง';

  @override
  String get beatBass => 'เบส';

  @override
  String get beatArpeggio => 'อาร์เปจจิโอ';

  @override
  String get drumLayers => 'เลเยอร์กลอง';

  @override
  String get drumKick => 'คิก';

  @override
  String get drumSnare => 'สแนร์';

  @override
  String get drumClap => 'ตบมือ';

  @override
  String get drumHiHat => 'ไฮแฮต';

  @override
  String get drumHiHatEighths => 'ไฮแฮต 1/8';

  @override
  String get drumOpenHat => 'โอเพนแฮต';

  @override
  String get drumTom => 'ทอม';

  @override
  String get keyTitle => 'คีย์';

  @override
  String get musicalScaleTitle => 'สเกลเสียง';

  @override
  String scaleTooltip(String scale) {
    return 'สเกล ($scale)';
  }

  @override
  String get backgroundTitle => 'พื้นหลัง';

  @override
  String get canvasBackgroundTitle => 'พื้นหลังผืนผ้าใบ';

  @override
  String get noBackground => 'ไม่มีพื้นหลัง';

  @override
  String get bgTabColor => 'สี';

  @override
  String get bgTabGradient => 'ไล่สี';

  @override
  String get bgTabPhoto => 'รูปภาพ';

  @override
  String get gallery => 'แกลเลอรี';

  @override
  String backgroundNumber(int number) {
    return 'พื้นหลัง #$number';
  }

  @override
  String get opacity => 'ความโปร่งแสง';

  @override
  String get eraser => 'ยางลบ';

  @override
  String get strokeSizeTitle => 'ขนาดเส้น';

  @override
  String strokeSizeTooltip(String size) {
    return 'ขนาดเส้น: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x รีเซ็ต';
  }

  @override
  String get exportSheetTitle => 'ส่งออกผลงานของคุณ';

  @override
  String get exportSheetSubtitle => 'ทุกอย่างสร้างขึ้นบนอุปกรณ์นี้';

  @override
  String get exportWavTitle => 'ไฟล์เสียง (WAV)';

  @override
  String get exportWavSubtitle => 'ลูปเต็มคุณภาพสูง (44.1 kHz)';

  @override
  String get exportMidiTitle => 'โน้ตดนตรี (MIDI)';

  @override
  String get exportMidiSubtitle => 'ไฟล์ .mid มาตรฐานสำหรับ DAW';

  @override
  String get saveDraftTitle => 'บันทึกแบบร่าง';

  @override
  String get saveDraftSubtitle => 'เก็บไว้แก้ไขต่อในแท็บแบบร่าง';

  @override
  String get projectSaved => 'บันทึกโปรเจกต์แล้ว';

  @override
  String exportedToLibrary(String format) {
    return 'ส่งออก $format ไปยังคลังเพลงแล้ว';
  }

  @override
  String get share => 'แชร์';

  @override
  String get refreshDrawingTitle => 'ล้างภาพวาด?';

  @override
  String get refreshDrawingBody =>
      'ล้างภาพวาดนี้ การกระทำนี้ไม่สามารถย้อนกลับได้';

  @override
  String get keepIt => 'เก็บไว้';

  @override
  String get clear => 'ล้าง';

  @override
  String get exitProjectTitle => 'ออกจากโปรเจกต์';

  @override
  String get exitProjectBody => 'โปรเจกต์ของคุณจะถูกบันทึกก่อนออกจากหน้านี้';

  @override
  String get stay => 'อยู่ต่อ';

  @override
  String get saveAndExit => 'บันทึกและออก';

  @override
  String get instSoftKey => 'คีย์นุ่ม';

  @override
  String get instMarimba => 'มาริมบา';

  @override
  String get instWarmSynth => 'ซินธ์อุ่น';

  @override
  String get instBells => 'ระฆัง';

  @override
  String get instPluck => 'ดีดสาย';

  @override
  String get instFlute => 'ฟลุต';

  @override
  String get instStrings => 'เครื่องสาย';

  @override
  String get instChime => 'กระดิ่ง';

  @override
  String get instBass => 'เบส';

  @override
  String get instEightBit => '8-บิต';

  @override
  String get instSynthBass => 'ซินธ์เบส';

  @override
  String get instGuitar => 'กีตาร์';

  @override
  String get instSaxophone => 'แซกโซโฟน';

  @override
  String get brushPen => 'ปากกา';

  @override
  String get brushPencil => 'ดินสอ';

  @override
  String get brushMarker => 'มาร์กเกอร์';

  @override
  String get brushSpray => 'สเปรย์';

  @override
  String get brushDotted => 'เส้นประ';

  @override
  String get brushPaintbrush => 'พู่กัน';

  @override
  String get sizeExtraSmall => 'เล็กมาก';

  @override
  String get sizeSmall => 'เล็ก';

  @override
  String get sizeMedium => 'กลาง';

  @override
  String get sizeLarge => 'ใหญ่';

  @override
  String get sizeExtraLarge => 'ใหญ่มาก';

  @override
  String get sizeHuge => 'ใหญ่พิเศษ';

  @override
  String get scalePentatonic => 'เพนทาโทนิก';

  @override
  String get scaleMajor => 'เมเจอร์';

  @override
  String get scaleMinor => 'ไมเนอร์';

  @override
  String get scaleBlues => 'บลูส์';

  @override
  String get scaleChromatic => 'โครมาติก';

  @override
  String get scaleMinorPentatonic => 'ไมเนอร์เพนทาโทนิก';

  @override
  String get scaleHarmonicMinor => 'ฮาร์มอนิกไมเนอร์';

  @override
  String get scaleDorian => 'โดเรียน';

  @override
  String get scalePhrygian => 'ฟริเจียน';

  @override
  String get scaleLydian => 'ลิเดียน';

  @override
  String get scaleMixolydian => 'มิกโซลิเดียน';

  @override
  String get tplMushroom => 'เห็ดป๊อป';

  @override
  String get tplSaucer => 'จานบิน';

  @override
  String get tplSailboat => 'ลมเรือใบ';

  @override
  String get tplPixelArcade => 'อาร์เคด 8-บิต';

  @override
  String get tplSunsetWaves => 'คลื่นยามเย็น';

  @override
  String get tplStarryChimes => 'ระฆังดวงดาว';

  @override
  String get tplJazzCat => 'แซกเที่ยงคืน';

  @override
  String get tplPixelHeart => 'จังหวะหัวใจพิกเซล';

  @override
  String get rateApp => 'ให้คะแนนแอป';

  @override
  String get instMeow => 'เหมียว';

  @override
  String get instKitty => 'ลูกแมว';

  @override
  String get instPurrBass => 'เบสเพอร์';

  @override
  String get tplMeowCat => 'แมวเหมียว';

  @override
  String get tplPixelKitty => 'คิตตี้พิกเซล';
}
