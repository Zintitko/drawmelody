// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => '猫を描く音楽：にゃー鳴き声メロディ';

  @override
  String get appShortName => '猫を描く音楽';

  @override
  String get appTagline => '猫を描けば、にゃーとメロディが響く';

  @override
  String get skip => 'スキップ';

  @override
  String get next => '次へ';

  @override
  String get getStarted => 'はじめる';

  @override
  String get onboardingTitle1 => 'メロディを描こう';

  @override
  String get onboardingBody1 => 'すべての線が音楽になります。';

  @override
  String get onboardingFeatureDraw => '自由に描く';

  @override
  String get onboardingFeatureHear => 'すぐ聴ける';

  @override
  String get onboardingFeatureFun => '楽しく作曲';

  @override
  String get onboardingTitle2 => '好きなスタイルで';

  @override
  String get onboardingBody2 => 'なめらかな線やポップなピクセルを試そう。';

  @override
  String get onboardingFeatureSwitch => 'モード切替';

  @override
  String get onboardingTitle3 => '自分らしくアレンジ';

  @override
  String get onboardingBody3 => 'テンプレート、カラー、楽器を選べます。';

  @override
  String get onboardingFeatureTemplates => 'テンプレート';

  @override
  String get onboardingFeatureColors => 'カラー';

  @override
  String get onboardingFeatureInstruments => '楽器';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabLibrary => 'ライブラリ';

  @override
  String get tabDrafts => '下書き';

  @override
  String get tabSettings => '設定';

  @override
  String get startCreating => '作曲をはじめよう';

  @override
  String get modeLine => 'ライン';

  @override
  String get modePixel => 'ピクセル';

  @override
  String get sectionTrend => 'トレンド';

  @override
  String get sectionFunIdeas => 'おすすめアイデア';

  @override
  String get newMelodyTitle => '新しいメロディ';

  @override
  String get newMelodySubtitle => '最初のひと描きにモードと楽器を選ぼう';

  @override
  String get startDrawing => '描きはじめる';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'すべて';

  @override
  String get filterAudioWav => 'オーディオ (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count 件';
  }

  @override
  String get noExportsTitle => '書き出しはまだありません';

  @override
  String get noExportsBody => 'キャンバス内の「書き出し」から WAV 音声や MIDI ノートを保存できます。';

  @override
  String get noDraftsTitle => '下書きはまだありません';

  @override
  String get noDraftsBody => 'ホームから新しく描き始めて保存すると、いつでも続きを編集できます。';

  @override
  String get untitledMelody => '無題のメロディ';

  @override
  String get sectionGeneral => '一般';

  @override
  String get language => '言語';

  @override
  String get chooseLanguage => '言語を選択';

  @override
  String get systemDefaultLanguage => 'システムの言語';

  @override
  String get apply => '適用';

  @override
  String get sectionSupport => 'サポート';

  @override
  String get shareApp => 'アプリを共有';

  @override
  String get shareAppText => '『猫を描く音楽：にゃー鳴き声メロディ』で猫の絵を描いて可愛いニャー音楽を作ろう！';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String appVersion(String version) {
    return 'アプリバージョン $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature をロック解除';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '短い動画を $total 回視聴（$watched/$total 完了）すると $feature を永久にロック解除できます。';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total 視聴済み';
  }

  @override
  String get loadingAd => '広告を読み込み中...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return '短い動画を見る ($watched/$total)';
  }

  @override
  String get notNow => '今はしない';

  @override
  String get rewardWatchFullVideo => 'ロック解除にカウントするには動画を最後まで視聴してください。';

  @override
  String get rewardMobileOnly => 'リワード広告は iOS および Android 端末で利用できます。';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと短い動画 $count 回でロック解除！',
      one: 'あと短い動画 1 回でロック解除！',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature（広告 $total 回視聴で解除）';
  }

  @override
  String get exportButton => '書き出し';

  @override
  String get wobblyLinesOn => 'ゆらぎ線：オン';

  @override
  String get wobblyLinesOff => 'ゆらぎ線：オフ';

  @override
  String get gridOn => 'グリッド：オン';

  @override
  String get gridOff => 'グリッド：オフ';

  @override
  String get drawTypeTitle => '描画モード';

  @override
  String get lineSubtitle => 'フリーハンドの線';

  @override
  String get pixelSubtitle => '楽しいピクセル';

  @override
  String get backingBeatsTitle => 'バッキングビート';

  @override
  String get clearAll => 'すべて解除';

  @override
  String get beatDrumKit => 'ドラムセット';

  @override
  String get beatBass => 'ベース';

  @override
  String get beatArpeggio => 'アルペジオ';

  @override
  String get drumLayers => 'ドラムレイヤー';

  @override
  String get drumKick => 'キック';

  @override
  String get drumSnare => 'スネア';

  @override
  String get drumClap => 'クラップ';

  @override
  String get drumHiHat => 'ハイハット';

  @override
  String get drumHiHatEighths => '8分ハイハット';

  @override
  String get drumOpenHat => 'オープンハット';

  @override
  String get drumTom => 'タム';

  @override
  String get keyTitle => 'キー';

  @override
  String get musicalScaleTitle => 'スケール';

  @override
  String scaleTooltip(String scale) {
    return 'スケール（$scale）';
  }

  @override
  String get backgroundTitle => '背景';

  @override
  String get canvasBackgroundTitle => 'キャンバス背景';

  @override
  String get noBackground => '背景なし';

  @override
  String get bgTabColor => 'カラー';

  @override
  String get bgTabGradient => 'グラデーション';

  @override
  String get bgTabPhoto => '写真';

  @override
  String get gallery => 'ギャラリー';

  @override
  String backgroundNumber(int number) {
    return '背景 #$number';
  }

  @override
  String get opacity => '不透明度';

  @override
  String get eraser => '消しゴム';

  @override
  String get strokeSizeTitle => '線の太さ';

  @override
  String strokeSizeTooltip(String size) {
    return '線の太さ：$size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x リセット';
  }

  @override
  String get exportSheetTitle => '作品を書き出そう。';

  @override
  String get exportSheetSubtitle => 'すべて端末内で生成されます。';

  @override
  String get exportWavTitle => 'オーディオ録音 (WAV)';

  @override
  String get exportWavSubtitle => '1ループ＋余韻 (44.1 kHz)';

  @override
  String get exportMidiTitle => '音楽ノート (MIDI)';

  @override
  String get exportMidiSubtitle => 'DAW 向け標準 .mid ファイル';

  @override
  String get saveDraftTitle => '下書きを保存';

  @override
  String get saveDraftSubtitle => '下書きタブからいつでも再編集可能';

  @override
  String get projectSaved => 'プロジェクトを保存しました';

  @override
  String exportedToLibrary(String format) {
    return '$format をライブラリに書き出しました';
  }

  @override
  String get share => '共有';

  @override
  String get refreshDrawingTitle => 'キャンバスをクリアしますか？';

  @override
  String get refreshDrawingBody => 'この描画を消去します。元に戻すことはできません。';

  @override
  String get keepIt => '残す';

  @override
  String get clear => 'クリア';

  @override
  String get exitProjectTitle => 'プロジェクトを終了';

  @override
  String get exitProjectBody => '終了する前にプロジェクトが保存されます。';

  @override
  String get stay => '続ける';

  @override
  String get saveAndExit => '保存して終了';

  @override
  String get instSoftKey => 'ソフトキー';

  @override
  String get instMarimba => 'マリンバ';

  @override
  String get instWarmSynth => 'ウォームシンセ';

  @override
  String get instBells => 'ベル';

  @override
  String get instPluck => 'プラック';

  @override
  String get instFlute => 'フルート';

  @override
  String get instStrings => 'ストリングス';

  @override
  String get instChime => 'チャイム';

  @override
  String get instBass => 'ベース';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'シンセベース';

  @override
  String get instGuitar => 'ギター';

  @override
  String get instSaxophone => 'サックス';

  @override
  String get brushPen => 'ペン';

  @override
  String get brushPencil => '鉛筆';

  @override
  String get brushMarker => 'マーカー';

  @override
  String get brushSpray => 'スプレー';

  @override
  String get brushDotted => 'ドット';

  @override
  String get brushPaintbrush => '筆';

  @override
  String get sizeExtraSmall => '極細';

  @override
  String get sizeSmall => '細';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '太';

  @override
  String get sizeExtraLarge => '極太';

  @override
  String get sizeHuge => '特大';

  @override
  String get scalePentatonic => 'ペンタトニック';

  @override
  String get scaleMajor => 'メジャー';

  @override
  String get scaleMinor => 'マイナー';

  @override
  String get scaleBlues => 'ブルース';

  @override
  String get scaleChromatic => 'クロマチック';

  @override
  String get scaleMinorPentatonic => 'マイナーペンタ';

  @override
  String get scaleHarmonicMinor => 'ハーモニックマイナー';

  @override
  String get scaleDorian => 'ドリアン';

  @override
  String get scalePhrygian => 'フリジアン';

  @override
  String get scaleLydian => 'リディアン';

  @override
  String get scaleMixolydian => 'ミクソリディアン';

  @override
  String get tplMushroom => 'きのこポップ';

  @override
  String get tplSaucer => '空飛ぶ円盤';

  @override
  String get tplSailboat => 'ヨットのそよ風';

  @override
  String get tplPixelArcade => '8-Bit アーケード';

  @override
  String get tplSunsetWaves => '夕焼けの波';

  @override
  String get tplStarryChimes => '星空チャイム';

  @override
  String get tplJazzCat => '真夜中のサックス';

  @override
  String get tplPixelHeart => 'ピクセルビート';

  @override
  String get rateApp => 'アプリを評価する';

  @override
  String get instMeow => 'ニャー';

  @override
  String get instKitty => 'こねこ';

  @override
  String get instPurrBass => 'ゴロゴロベース';

  @override
  String get tplMeowCat => 'ニャーキャット';

  @override
  String get tplPixelKitty => 'ドットこねこ';
}
