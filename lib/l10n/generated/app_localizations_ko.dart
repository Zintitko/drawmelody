// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => '고양이 그리기 음악: 야옹 사운드';

  @override
  String get appShortName => '고양이 그리기 음악';

  @override
  String get appTagline => '고양이를 그리면 야옹 멜로디가 들려요';

  @override
  String get skip => '건너뛰기';

  @override
  String get next => '다음';

  @override
  String get getStarted => '시작하기';

  @override
  String get onboardingTitle1 => '멜로디를 그려요';

  @override
  String get onboardingBody1 => '모든 선이 아름다운 소리가 됩니다.';

  @override
  String get onboardingFeatureDraw => '자유롭게 그리기';

  @override
  String get onboardingFeatureHear => '바로 듣기';

  @override
  String get onboardingFeatureFun => '즐겁게 연주';

  @override
  String get onboardingTitle2 => '나만의 방식으로';

  @override
  String get onboardingBody2 => '부드러운 선이나 톡톡 튀는 픽셀을 써 보세요.';

  @override
  String get onboardingFeatureSwitch => '모드 전환';

  @override
  String get onboardingTitle3 => '나만의 개성 담기';

  @override
  String get onboardingBody3 => '템플릿, 색상, 악기를 골라 보세요.';

  @override
  String get onboardingFeatureTemplates => '템플릿';

  @override
  String get onboardingFeatureColors => '색상';

  @override
  String get onboardingFeatureInstruments => '악기';

  @override
  String get tabHome => '홈';

  @override
  String get tabLibrary => '보관함';

  @override
  String get tabDrafts => '임시저장';

  @override
  String get tabSettings => '설정';

  @override
  String get startCreating => '창작 시작하기';

  @override
  String get modeLine => '라인';

  @override
  String get modePixel => '픽셀';

  @override
  String get sectionTrend => '인기';

  @override
  String get sectionFunIdeas => '재미있는 아이디어';

  @override
  String get newMelodyTitle => '새 멜로디';

  @override
  String get newMelodySubtitle => '첫 선을 위한 모드와 악기를 선택하세요';

  @override
  String get startDrawing => '그리기 시작';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => '전체';

  @override
  String get filterAudioWav => '오디오 (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count개';
  }

  @override
  String get noExportsTitle => '내보낸 파일이 없습니다';

  @override
  String get noExportsBody => '그림 화면에서 내보내기를 눌러 WAV 오디오나 MIDI 노트를 저장하세요.';

  @override
  String get noDraftsTitle => '저장된 임시파일이 없습니다';

  @override
  String get noDraftsBody => '홈에서 새 그림을 시작하고 저장하면 언제든 이어서 편집할 수 있어요.';

  @override
  String get untitledMelody => '제목 없는 멜로디';

  @override
  String get sectionGeneral => '일반';

  @override
  String get language => '언어';

  @override
  String get chooseLanguage => '언어 선택';

  @override
  String get systemDefaultLanguage => '시스템 기본값';

  @override
  String get apply => '적용';

  @override
  String get sectionSupport => '지원';

  @override
  String get shareApp => '앱 공유하기';

  @override
  String get shareAppText =>
      '고양이 그리기 음악: 야옹 사운드로 귀여운 고양이 그림을 그리고 야옹 노래를 만들어 보세요!';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String appVersion(String version) {
    return '앱 버전 $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return '$feature 잠금 해제';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return '짧은 동영상 $total편을 시청($watched/$total 완료)하여 $feature을(를) 영구적으로 잠금 해제하세요.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total 시청 완료';
  }

  @override
  String get loadingAd => '광고 불러오는 중...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return '짧은 동영상 보기 ($watched/$total)';
  }

  @override
  String get notNow => '나중에';

  @override
  String get rewardWatchFullVideo => '잠금 해제를 위해 동영상을 끝까지 시청해 주세요.';

  @override
  String get rewardMobileOnly => '보상형 광고는 iOS 및 Android 기기에서 이용 가능합니다.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '좋아요! 짧은 동영상 $count편만 더 보면 해제됩니다.',
      one: '좋아요! 짧은 동영상 1편만 더 보면 해제됩니다.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (광고 $total회 시청으로 해제)';
  }

  @override
  String get exportButton => '내보내기';

  @override
  String get wobblyLinesOn => '흔들리는 선: 켜짐';

  @override
  String get wobblyLinesOff => '흔들리는 선: 꺼짐';

  @override
  String get gridOn => '격자: 켜짐';

  @override
  String get gridOff => '격자: 꺼짐';

  @override
  String get drawTypeTitle => '그리기 모드';

  @override
  String get lineSubtitle => '자유로운 선';

  @override
  String get pixelSubtitle => '아기자기한 픽셀';

  @override
  String get backingBeatsTitle => '배경 비트';

  @override
  String get clearAll => '모두 끄기';

  @override
  String get beatDrumKit => '드럼 킷';

  @override
  String get beatBass => '베이스';

  @override
  String get beatArpeggio => '아르페지오';

  @override
  String get drumLayers => '드럼 레이어';

  @override
  String get drumKick => '킥';

  @override
  String get drumSnare => '스네어';

  @override
  String get drumClap => '클랩';

  @override
  String get drumHiHat => '하이햇';

  @override
  String get drumHiHatEighths => '8분 하이햇';

  @override
  String get drumOpenHat => '오픈 햇';

  @override
  String get drumTom => '탐';

  @override
  String get keyTitle => '조성';

  @override
  String get musicalScaleTitle => '음계';

  @override
  String scaleTooltip(String scale) {
    return '음계 ($scale)';
  }

  @override
  String get backgroundTitle => '배경';

  @override
  String get canvasBackgroundTitle => '캔버스 배경';

  @override
  String get noBackground => '배경 없음';

  @override
  String get bgTabColor => '색상';

  @override
  String get bgTabGradient => '그라데이션';

  @override
  String get bgTabPhoto => '사진';

  @override
  String get gallery => '갤러리';

  @override
  String backgroundNumber(int number) {
    return '배경 #$number';
  }

  @override
  String get opacity => '불투명도';

  @override
  String get eraser => '지우개';

  @override
  String get strokeSizeTitle => '선 굵기';

  @override
  String strokeSizeTooltip(String size) {
    return '선 굵기: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x 초기화';
  }

  @override
  String get exportSheetTitle => '나만의 작품을 내보내세요.';

  @override
  String get exportSheetSubtitle => '모든 작업이 기기에서 바로 생성됩니다.';

  @override
  String get exportWavTitle => '오디오 녹음 (WAV)';

  @override
  String get exportWavSubtitle => '완전한 루프 + 잔향 (44.1 kHz)';

  @override
  String get exportMidiTitle => '음악 노트 (MIDI)';

  @override
  String get exportMidiSubtitle => 'DAW용 표준 .mid 파일';

  @override
  String get saveDraftTitle => '임시저장';

  @override
  String get saveDraftSubtitle => '임시저장 탭에서 언제든 수정 가능';

  @override
  String get projectSaved => '프로젝트가 저장되었습니다';

  @override
  String exportedToLibrary(String format) {
    return '$format 파일이 보관함에 저장되었습니다';
  }

  @override
  String get share => '공유';

  @override
  String get refreshDrawingTitle => '그림을 지울까요?';

  @override
  String get refreshDrawingBody => '현재 그림이 삭제되며 되돌릴 수 없습니다.';

  @override
  String get keepIt => '유지하기';

  @override
  String get clear => '지우기';

  @override
  String get exitProjectTitle => '프로젝트 나가기';

  @override
  String get exitProjectBody => '화면을 나가기 전에 프로젝트가 저장됩니다.';

  @override
  String get stay => '계속하기';

  @override
  String get saveAndExit => '저장 후 나가기';

  @override
  String get instSoftKey => '소프트 키';

  @override
  String get instMarimba => '마림바';

  @override
  String get instWarmSynth => '따뜻한 신스';

  @override
  String get instBells => '벨';

  @override
  String get instPluck => '플럭';

  @override
  String get instFlute => '플루트';

  @override
  String get instStrings => '스트링';

  @override
  String get instChime => '차임';

  @override
  String get instBass => '베이스';

  @override
  String get instEightBit => '8-비트';

  @override
  String get instSynthBass => '신스 베이스';

  @override
  String get instGuitar => '기타';

  @override
  String get instSaxophone => '색소폰';

  @override
  String get brushPen => '펜';

  @override
  String get brushPencil => '연필';

  @override
  String get brushMarker => '마커';

  @override
  String get brushSpray => '스프레이';

  @override
  String get brushDotted => '점선';

  @override
  String get brushPaintbrush => '붓';

  @override
  String get sizeExtraSmall => '아주 얇게';

  @override
  String get sizeSmall => '얇게';

  @override
  String get sizeMedium => '보통';

  @override
  String get sizeLarge => '굵게';

  @override
  String get sizeExtraLarge => '아주 굵게';

  @override
  String get sizeHuge => '최대';

  @override
  String get scalePentatonic => '펜타토닉';

  @override
  String get scaleMajor => '장조';

  @override
  String get scaleMinor => '단조';

  @override
  String get scaleBlues => '블루스';

  @override
  String get scaleChromatic => '반음계';

  @override
  String get scaleMinorPentatonic => '마이너 펜타토닉';

  @override
  String get scaleHarmonicMinor => '화성 단음계';

  @override
  String get scaleDorian => '도리안';

  @override
  String get scalePhrygian => '프리지안';

  @override
  String get scaleLydian => '리디안';

  @override
  String get scaleMixolydian => '믹소리디안';

  @override
  String get tplMushroom => '버섯 팝';

  @override
  String get tplSaucer => '비행접시';

  @override
  String get tplSailboat => '요트 산들바람';

  @override
  String get tplPixelArcade => '8-비트 아케이드';

  @override
  String get tplSunsetWaves => '노을 파도';

  @override
  String get tplStarryChimes => '별빛 차임';

  @override
  String get tplJazzCat => '미드나잇 색소폰';

  @override
  String get tplPixelHeart => '픽셀 심장박동';

  @override
  String get rateApp => '앱 평가하기';

  @override
  String get instMeow => '야옹';

  @override
  String get instKitty => '아기고양이';

  @override
  String get instPurrBass => '골골송 베이스';

  @override
  String get tplMeowCat => '야옹 고양이';

  @override
  String get tplPixelKitty => '픽셀 키티';
}
