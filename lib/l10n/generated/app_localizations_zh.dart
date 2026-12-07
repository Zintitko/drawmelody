// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => '画猫音乐：喵喵声音旋律创作';

  @override
  String get appShortName => '画猫音乐';

  @override
  String get appTagline => '画一只小猫，听一段喵喵旋律';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get getStarted => '开始创作';

  @override
  String get onboardingTitle1 => '画一段旋律';

  @override
  String get onboardingBody1 => '将每一笔化为动听乐声。';

  @override
  String get onboardingFeatureDraw => '自由绘画';

  @override
  String get onboardingFeatureHear => '即时聆听';

  @override
  String get onboardingFeatureFun => '轻松有趣';

  @override
  String get onboardingTitle2 => '随心创作';

  @override
  String get onboardingBody2 => '体验流畅线条或趣味像素模式。';

  @override
  String get onboardingFeatureSwitch => '切换模式';

  @override
  String get onboardingTitle3 => '打造专属风格';

  @override
  String get onboardingBody3 => '挑选模板、色彩与多种乐器。';

  @override
  String get onboardingFeatureTemplates => '模板';

  @override
  String get onboardingFeatureColors => '色彩';

  @override
  String get onboardingFeatureInstruments => '乐器';

  @override
  String get tabHome => '首页';

  @override
  String get tabLibrary => '音乐库';

  @override
  String get tabDrafts => '草稿';

  @override
  String get tabSettings => '设置';

  @override
  String get startCreating => '开始创作';

  @override
  String get modeLine => '线条';

  @override
  String get modePixel => '像素';

  @override
  String get sectionTrend => '热门';

  @override
  String get sectionFunIdeas => '趣味灵感';

  @override
  String get newMelodyTitle => '新建旋律';

  @override
  String get newMelodySubtitle => '选择模式与乐器，画出你的第一笔';

  @override
  String get startDrawing => '开始绘画';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => '全部';

  @override
  String get filterAudioWav => '音频 (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count 项';
  }

  @override
  String get noExportsTitle => '暂无导出作品';

  @override
  String get noExportsBody => '在画布中点击“导出”即可保存 WAV 音频或 MIDI 音符。';

  @override
  String get noDraftsTitle => '暂无保存的草稿';

  @override
  String get noDraftsBody => '从首页开始新创作并保存，随时继续编辑。';

  @override
  String get untitledMelody => '未命名旋律';

  @override
  String get sectionGeneral => '通用';

  @override
  String get language => '语言';

  @override
  String get chooseLanguage => '选择语言';

  @override
  String get systemDefaultLanguage => '跟随系统';

  @override
  String get apply => '应用';

  @override
  String get sectionSupport => '支持';

  @override
  String get shareApp => '分享应用';

  @override
  String get shareAppText => '用《画猫音乐：喵喵声音旋律创作》画出可爱猫咪，听它唱出动听旋律！';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String appVersion(String version) {
    return '应用版本 $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '解锁 $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '观看 $total 个短视频（已完成 $watched/$total）即可永久解锁 $feature。';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '已观看 $watched / $total';
  }

  @override
  String get loadingAd => '正在加载广告...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return '观看短视频 ($watched/$total)';
  }

  @override
  String get notNow => '暂不';

  @override
  String get rewardWatchFullVideo => '请完整观看视频以累计解锁次数，准备好后再试。';

  @override
  String get rewardMobileOnly => '激励视频广告仅支持 iOS 与 Android 设备。';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '太棒了！还差 $count 个短视频即可解锁。',
      one: '太棒了！再看 1 个短视频即可解锁。',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature（观看 $total 次广告解锁）';
  }

  @override
  String get exportButton => '导出';

  @override
  String get wobblyLinesOn => '动态手绘线：开';

  @override
  String get wobblyLinesOff => '动态手绘线：关';

  @override
  String get gridOn => '网格：开';

  @override
  String get gridOff => '网格：关';

  @override
  String get drawTypeTitle => '绘画模式';

  @override
  String get lineSubtitle => '自由手绘线条';

  @override
  String get pixelSubtitle => '趣味像素方块';

  @override
  String get backingBeatsTitle => '伴奏节拍';

  @override
  String get clearAll => '全部清除';

  @override
  String get beatDrumKit => '架子鼓';

  @override
  String get beatBass => '贝斯';

  @override
  String get beatArpeggio => '琶音';

  @override
  String get drumLayers => '鼓组音轨';

  @override
  String get drumKick => '底鼓';

  @override
  String get drumSnare => '军鼓';

  @override
  String get drumClap => '拍手';

  @override
  String get drumHiHat => '踩镲';

  @override
  String get drumHiHatEighths => '八分踩镲';

  @override
  String get drumOpenHat => '开镲';

  @override
  String get drumTom => '通鼓';

  @override
  String get keyTitle => '调性';

  @override
  String get musicalScaleTitle => '音阶';

  @override
  String scaleTooltip(String scale) {
    return '音阶（$scale）';
  }

  @override
  String get backgroundTitle => '背景';

  @override
  String get canvasBackgroundTitle => '画布背景';

  @override
  String get noBackground => '无背景';

  @override
  String get bgTabColor => '纯色';

  @override
  String get bgTabGradient => '渐变';

  @override
  String get bgTabPhoto => '图片';

  @override
  String get gallery => '相册';

  @override
  String backgroundNumber(int number) {
    return '背景 #$number';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get eraser => '橡皮擦';

  @override
  String get strokeSizeTitle => '画笔粗细';

  @override
  String strokeSizeTooltip(String size) {
    return '画笔粗细：$size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x 重置';
  }

  @override
  String get exportSheetTitle => '导出你的音乐作品。';

  @override
  String get exportSheetSubtitle => '所有音频均在本机生成。';

  @override
  String get exportWavTitle => '音频录制 (WAV)';

  @override
  String get exportWavSubtitle => '完整循环与尾音 (44.1 kHz)';

  @override
  String get exportMidiTitle => '音乐音符 (MIDI)';

  @override
  String get exportMidiSubtitle => '适用于 DAW 的标准 .mid 文件';

  @override
  String get saveDraftTitle => '保存草稿';

  @override
  String get saveDraftSubtitle => '保存在草稿页，随时继续编辑';

  @override
  String get projectSaved => '作品已保存';

  @override
  String exportedToLibrary(String format) {
    return '已将 $format 导出到音乐库';
  }

  @override
  String get share => '分享';

  @override
  String get refreshDrawingTitle => '清空画布？';

  @override
  String get refreshDrawingBody => '将清空当前画作，此操作无法撤销。';

  @override
  String get keepIt => '保留';

  @override
  String get clear => '清空';

  @override
  String get exitProjectTitle => '退出当前作品';

  @override
  String get exitProjectBody => '离开前将自动保存你的作品。';

  @override
  String get stay => '留下';

  @override
  String get saveAndExit => '保存并退出';

  @override
  String get instSoftKey => '柔音键盘';

  @override
  String get instMarimba => '马林巴';

  @override
  String get instWarmSynth => '温暖合成器';

  @override
  String get instBells => '钟琴';

  @override
  String get instPluck => '拨弦';

  @override
  String get instFlute => '长笛';

  @override
  String get instStrings => '弦乐';

  @override
  String get instChime => '风铃';

  @override
  String get instBass => '贝斯';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => '合成贝斯';

  @override
  String get instGuitar => '吉他';

  @override
  String get instSaxophone => '萨克斯';

  @override
  String get brushPen => '钢笔';

  @override
  String get brushPencil => '铅笔';

  @override
  String get brushMarker => '马克笔';

  @override
  String get brushSpray => '喷枪';

  @override
  String get brushDotted => '点状笔';

  @override
  String get brushPaintbrush => '画刷';

  @override
  String get sizeExtraSmall => '极细';

  @override
  String get sizeSmall => '细';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '粗';

  @override
  String get sizeExtraLarge => '很粗';

  @override
  String get sizeHuge => '特粗';

  @override
  String get scalePentatonic => '五声音阶';

  @override
  String get scaleMajor => '大调';

  @override
  String get scaleMinor => '小调';

  @override
  String get scaleBlues => '布鲁斯';

  @override
  String get scaleChromatic => '半音阶';

  @override
  String get scaleMinorPentatonic => '小调五声';

  @override
  String get scaleHarmonicMinor => '和声小调';

  @override
  String get scaleDorian => '多利亚';

  @override
  String get scalePhrygian => '弗里吉亚';

  @override
  String get scaleLydian => '利底亚';

  @override
  String get scaleMixolydian => '混合利底亚';

  @override
  String get tplMushroom => '蘑菇流行';

  @override
  String get tplSaucer => '飞碟漫游';

  @override
  String get tplSailboat => '帆船微风';

  @override
  String get tplPixelArcade => '8-Bit 街机';

  @override
  String get tplSunsetWaves => '落日海浪';

  @override
  String get tplStarryChimes => '星空风铃';

  @override
  String get tplJazzCat => '午夜萨克斯';

  @override
  String get tplPixelHeart => '像素心跳';

  @override
  String get rateApp => '为应用评分';

  @override
  String get instMeow => '喵喵';

  @override
  String get instKitty => '小奶猫';

  @override
  String get instPurrBass => '呼噜贝斯';

  @override
  String get tplMeowCat => '喵喵猫咪';

  @override
  String get tplPixelKitty => '像素小猫';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appName => '畫貓音樂：喵喵聲音旋律創作';

  @override
  String get appShortName => '畫貓音樂';

  @override
  String get appTagline => '畫一隻小貓，聽一段喵喵旋律';

  @override
  String get skip => '略過';

  @override
  String get next => '下一步';

  @override
  String get getStarted => '開始創作';

  @override
  String get onboardingTitle1 => '畫一段旋律';

  @override
  String get onboardingBody1 => '讓每一筆都化為動聽樂聲。';

  @override
  String get onboardingFeatureDraw => '自由繪畫';

  @override
  String get onboardingFeatureHear => '即時聆聽';

  @override
  String get onboardingFeatureFun => '輕鬆有趣';

  @override
  String get onboardingTitle2 => '隨心創作';

  @override
  String get onboardingBody2 => '體驗流暢線條或趣味像素模式。';

  @override
  String get onboardingFeatureSwitch => '切換模式';

  @override
  String get onboardingTitle3 => '打造專屬風格';

  @override
  String get onboardingBody3 => '挑選範本、色彩與多種樂器。';

  @override
  String get onboardingFeatureTemplates => '範本';

  @override
  String get onboardingFeatureColors => '色彩';

  @override
  String get onboardingFeatureInstruments => '樂器';

  @override
  String get tabHome => '首頁';

  @override
  String get tabLibrary => '音樂庫';

  @override
  String get tabDrafts => '草稿';

  @override
  String get tabSettings => '設定';

  @override
  String get startCreating => '開始創作';

  @override
  String get modeLine => '線條';

  @override
  String get modePixel => '像素';

  @override
  String get sectionTrend => '熱門';

  @override
  String get sectionFunIdeas => '趣味靈感';

  @override
  String get newMelodyTitle => '新增旋律';

  @override
  String get newMelodySubtitle => '選擇模式與樂器，畫出你的第一筆';

  @override
  String get startDrawing => '開始繪畫';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => '全部';

  @override
  String get filterAudioWav => '音訊 (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count 項';
  }

  @override
  String get noExportsTitle => '尚無匯出作品';

  @override
  String get noExportsBody => '在畫布中點擊「匯出」即可儲存 WAV 音訊或 MIDI 音符。';

  @override
  String get noDraftsTitle => '尚無儲存的草稿';

  @override
  String get noDraftsBody => '從首頁開始新創作並儲存，隨時繼續編輯。';

  @override
  String get untitledMelody => '未命名旋律';

  @override
  String get sectionGeneral => '一般';

  @override
  String get language => '語言';

  @override
  String get chooseLanguage => '選擇語言';

  @override
  String get systemDefaultLanguage => '跟隨系統';

  @override
  String get apply => '套用';

  @override
  String get sectionSupport => '支援';

  @override
  String get shareApp => '分享應用程式';

  @override
  String get shareAppText => '用《畫貓音樂：喵喵聲音旋律創作》畫出可愛貓咪，聽牠唱出動聽旋律！';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String appVersion(String version) {
    return '應用程式版本 $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '解鎖 $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '觀看 $total 段短影片（已完成 $watched/$total）即可永久解鎖 $feature。';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '已觀看 $watched / $total';
  }

  @override
  String get loadingAd => '正在載入廣告...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return '觀看短影片 ($watched/$total)';
  }

  @override
  String get notNow => '暫不';

  @override
  String get rewardWatchFullVideo => '請完整觀看影片以累計解鎖次數，準備好後再試。';

  @override
  String get rewardMobileOnly => '獎勵影片廣告僅支援 iOS 與 Android 裝置。';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '太棒了！還差 $count 段短影片即可解鎖。',
      one: '太棒了！再看 1 段短影片即可解鎖。',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature（觀看 $total 次廣告解鎖）';
  }

  @override
  String get exportButton => '匯出';

  @override
  String get wobblyLinesOn => '動態手繪線：開';

  @override
  String get wobblyLinesOff => '動態手繪線：關';

  @override
  String get gridOn => '格線：開';

  @override
  String get gridOff => '格線：關';

  @override
  String get drawTypeTitle => '繪畫模式';

  @override
  String get lineSubtitle => '自由手繪線條';

  @override
  String get pixelSubtitle => '趣味像素方塊';

  @override
  String get backingBeatsTitle => '伴奏節拍';

  @override
  String get clearAll => '全部清除';

  @override
  String get beatDrumKit => '爵士鼓';

  @override
  String get beatBass => '貝斯';

  @override
  String get beatArpeggio => '琶音';

  @override
  String get drumLayers => '鼓組音軌';

  @override
  String get drumKick => '大鼓';

  @override
  String get drumSnare => '小鼓';

  @override
  String get drumClap => '拍手';

  @override
  String get drumHiHat => '腳踏鈸';

  @override
  String get drumHiHatEighths => '八分腳踏鈸';

  @override
  String get drumOpenHat => '開鈸';

  @override
  String get drumTom => '中鼓';

  @override
  String get keyTitle => '調性';

  @override
  String get musicalScaleTitle => '音階';

  @override
  String scaleTooltip(String scale) {
    return '音階（$scale）';
  }

  @override
  String get backgroundTitle => '背景';

  @override
  String get canvasBackgroundTitle => '畫布背景';

  @override
  String get noBackground => '無背景';

  @override
  String get bgTabColor => '純色';

  @override
  String get bgTabGradient => '漸層';

  @override
  String get bgTabPhoto => '圖片';

  @override
  String get gallery => '相簿';

  @override
  String backgroundNumber(int number) {
    return '背景 #$number';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get eraser => '橡皮擦';

  @override
  String get strokeSizeTitle => '筆刷粗細';

  @override
  String strokeSizeTooltip(String size) {
    return '筆刷粗細：$size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x 重設';
  }

  @override
  String get exportSheetTitle => '匯出你的音樂作品。';

  @override
  String get exportSheetSubtitle => '所有音訊皆在本機產生。';

  @override
  String get exportWavTitle => '音訊錄製 (WAV)';

  @override
  String get exportWavSubtitle => '完整循環與尾音 (44.1 kHz)';

  @override
  String get exportMidiTitle => '音樂音符 (MIDI)';

  @override
  String get exportMidiSubtitle => '適用於 DAW 的標準 .mid 檔案';

  @override
  String get saveDraftTitle => '儲存草稿';

  @override
  String get saveDraftSubtitle => '儲存在草稿分頁，隨時繼續編輯';

  @override
  String get projectSaved => '作品已儲存';

  @override
  String exportedToLibrary(String format) {
    return '已將 $format 匯出至音樂庫';
  }

  @override
  String get share => '分享';

  @override
  String get refreshDrawingTitle => '清空畫布？';

  @override
  String get refreshDrawingBody => '將清空目前畫作，此操作無法復原。';

  @override
  String get keepIt => '保留';

  @override
  String get clear => '清空';

  @override
  String get exitProjectTitle => '離開目前作品';

  @override
  String get exitProjectBody => '離開前將自動儲存你的作品。';

  @override
  String get stay => '留下';

  @override
  String get saveAndExit => '儲存並離開';

  @override
  String get instSoftKey => '柔音鍵盤';

  @override
  String get instMarimba => '馬林巴';

  @override
  String get instWarmSynth => '溫暖合成器';

  @override
  String get instBells => '鐘琴';

  @override
  String get instPluck => '撥弦';

  @override
  String get instFlute => '長笛';

  @override
  String get instStrings => '弦樂';

  @override
  String get instChime => '風鈴';

  @override
  String get instBass => '貝斯';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => '合成貝斯';

  @override
  String get instGuitar => '吉他';

  @override
  String get instSaxophone => '薩克斯風';

  @override
  String get brushPen => '鋼筆';

  @override
  String get brushPencil => '鉛筆';

  @override
  String get brushMarker => '麥克筆';

  @override
  String get brushSpray => '噴槍';

  @override
  String get brushDotted => '點狀筆';

  @override
  String get brushPaintbrush => '畫刷';

  @override
  String get sizeExtraSmall => '極細';

  @override
  String get sizeSmall => '細';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '粗';

  @override
  String get sizeExtraLarge => '很粗';

  @override
  String get sizeHuge => '特粗';

  @override
  String get scalePentatonic => '五聲音階';

  @override
  String get scaleMajor => '大調';

  @override
  String get scaleMinor => '小調';

  @override
  String get scaleBlues => '藍調';

  @override
  String get scaleChromatic => '半音階';

  @override
  String get scaleMinorPentatonic => '小調五聲';

  @override
  String get scaleHarmonicMinor => '和聲小調';

  @override
  String get scaleDorian => '多利亞';

  @override
  String get scalePhrygian => '弗里吉亞';

  @override
  String get scaleLydian => '利底亞';

  @override
  String get scaleMixolydian => '混合利底亞';

  @override
  String get tplMushroom => '蘑菇流行';

  @override
  String get tplSaucer => '飛碟漫遊';

  @override
  String get tplSailboat => '帆船微風';

  @override
  String get tplPixelArcade => '8-Bit 街機';

  @override
  String get tplSunsetWaves => '落日海浪';

  @override
  String get tplStarryChimes => '星空風鈴';

  @override
  String get tplJazzCat => '午夜薩克斯';

  @override
  String get tplPixelHeart => '像素心跳';

  @override
  String get rateApp => '為應用程式評分';

  @override
  String get instMeow => '喵喵';

  @override
  String get instKitty => '小奶貓';

  @override
  String get instPurrBass => '呼嚕貝斯';

  @override
  String get tplMeowCat => '喵喵貓咪';

  @override
  String get tplPixelKitty => '像素小貓';
}
