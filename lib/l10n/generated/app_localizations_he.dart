// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: צלילי מיאו';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'ציירו חתול ושמעו מנגינת מיאו';

  @override
  String get skip => 'דלג';

  @override
  String get next => 'הבא';

  @override
  String get getStarted => 'בוא נתחיל';

  @override
  String get onboardingTitle1 => 'צייר מנגינה';

  @override
  String get onboardingBody1 => 'הפוך כל משיכת מכחול לצליל.';

  @override
  String get onboardingFeatureDraw => 'צייר בחופשיות';

  @override
  String get onboardingFeatureHear => 'שמע מיד';

  @override
  String get onboardingFeatureFun => 'תיהנה';

  @override
  String get onboardingTitle2 => 'צור בדרך שלך';

  @override
  String get onboardingBody2 => 'נסה קווים זורמים או פיקסלים מהנים.';

  @override
  String get onboardingFeatureSwitch => 'החלף מצב';

  @override
  String get onboardingTitle3 => 'הפוך את זה לשלך';

  @override
  String get onboardingBody3 => 'בחר תבנית, צבעים וכלי נגינה.';

  @override
  String get onboardingFeatureTemplates => 'תבניות';

  @override
  String get onboardingFeatureColors => 'צבעים';

  @override
  String get onboardingFeatureInstruments => 'כלים';

  @override
  String get tabHome => 'בית';

  @override
  String get tabLibrary => 'ספרייה';

  @override
  String get tabDrafts => 'טיוטות';

  @override
  String get tabSettings => 'הגדרות';

  @override
  String get startCreating => 'התחל ליצור';

  @override
  String get modeLine => 'קו';

  @override
  String get modePixel => 'פיקסל';

  @override
  String get sectionTrend => 'פופולרי';

  @override
  String get sectionFunIdeas => 'רעיונות מהנים';

  @override
  String get newMelodyTitle => 'מנגינה חדשה';

  @override
  String get newMelodySubtitle => 'בחר מצב וכלי נגינה לקו הראשון שלך';

  @override
  String get startDrawing => 'התחל לצייר';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'הכול';

  @override
  String get filterAudioWav => 'שמע (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count פריטים';
  }

  @override
  String get noExportsTitle => 'אין עדיין ייצוא';

  @override
  String get noExportsBody =>
      'לחץ על ייצוא בכל ציור כדי לשמור קובץ WAV או תווי MIDI.';

  @override
  String get noDraftsTitle => 'אין עדיין טיוטות';

  @override
  String get noDraftsBody =>
      'התחל ציור חדש ממסך הבית ושמור אותו לעריכה בכל עת.';

  @override
  String get untitledMelody => 'מנגינה ללא שם';

  @override
  String get sectionGeneral => 'כללי';

  @override
  String get language => 'שפה';

  @override
  String get chooseLanguage => 'בחר שפה';

  @override
  String get systemDefaultLanguage => 'ברירת מחדל של המערכת';

  @override
  String get apply => 'החל';

  @override
  String get sectionSupport => 'תמיכה';

  @override
  String get shareApp => 'שתף אפליקציה';

  @override
  String get shareAppText =>
      'ציירו חתול וצרו מוזיקת מיאו עם Draw Cat Music: צלילי מיאו!';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String appVersion(String version) {
    return 'גרסת אפליקציה $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'פתח את $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'צפה ב-$total סרטונים קצרים ($watched/$total הושלמו) כדי לפתוח את $feature לצמיתות.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return 'נצפו $watched / $total';
  }

  @override
  String get loadingAd => 'טוען פרסומת...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'צפה בסרטון קצר ($watched/$total)';
  }

  @override
  String get notNow => 'לא עכשיו';

  @override
  String get rewardWatchFullVideo =>
      'צפה בסרטון המלא כדי שייספר לפתיחה. נסה שוב כשתהיה מוכן.';

  @override
  String get rewardMobileOnly =>
      'פרסומות מתגמלות זמינות במכשירי iOS ו-Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מעולה! נשארו $count סרטונים קצרים לפתיחה.',
      one: 'מעולה! נשאר רק סרטון קצר אחד לפתיחה.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (צפה ב-$total פרסומות לפתיחה)';
  }

  @override
  String get exportButton => 'ייצוא';

  @override
  String get wobblyLinesOn => 'קווים רוטטים: פעיל';

  @override
  String get wobblyLinesOff => 'קווים רוטטים: כבוי';

  @override
  String get gridOn => 'רשת: פעילה';

  @override
  String get gridOff => 'רשת: כבויה';

  @override
  String get drawTypeTitle => 'סוג ציור';

  @override
  String get lineSubtitle => 'קווים חופשיים';

  @override
  String get pixelSubtitle => 'קוביות מהנות';

  @override
  String get backingBeatsTitle => 'מקצבי רקע';

  @override
  String get clearAll => 'נקה הכול';

  @override
  String get beatDrumKit => 'תופים';

  @override
  String get beatBass => 'בס';

  @override
  String get beatArpeggio => 'ארפג׳יו';

  @override
  String get drumLayers => 'שכבות תופים';

  @override
  String get drumKick => 'קיק';

  @override
  String get drumSnare => 'סנייר';

  @override
  String get drumClap => 'מחיאות';

  @override
  String get drumHiHat => 'היי-האט';

  @override
  String get drumHiHatEighths => 'היי-האט שמיניות';

  @override
  String get drumOpenHat => 'היי-האט פתוח';

  @override
  String get drumTom => 'טום';

  @override
  String get keyTitle => 'סולם בסיס';

  @override
  String get musicalScaleTitle => 'סולם מוזיקלי';

  @override
  String scaleTooltip(String scale) {
    return 'סולם ($scale)';
  }

  @override
  String get backgroundTitle => 'רקע';

  @override
  String get canvasBackgroundTitle => 'רקע הקנבס';

  @override
  String get noBackground => 'ללא רקע';

  @override
  String get bgTabColor => 'צבע';

  @override
  String get bgTabGradient => 'הדרגה';

  @override
  String get bgTabPhoto => 'תמונה';

  @override
  String get gallery => 'גלריה';

  @override
  String backgroundNumber(int number) {
    return 'רקע #$number';
  }

  @override
  String get opacity => 'שקיפות';

  @override
  String get eraser => 'מחק';

  @override
  String get strokeSizeTitle => 'עובי קו';

  @override
  String strokeSizeTooltip(String size) {
    return 'עובי קו: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x איפוס';
  }

  @override
  String get exportSheetTitle => 'ייצא את היצירה שלך.';

  @override
  String get exportSheetSubtitle => 'הכול נוצר ישירות במכשיר שלך.';

  @override
  String get exportWavTitle => 'הקלטת שמע (WAV)';

  @override
  String get exportWavSubtitle => 'לופ מלא באיכות 44.1 kHz';

  @override
  String get exportMidiTitle => 'תווי מוזיקה (MIDI)';

  @override
  String get exportMidiSubtitle => 'קובץ .mid סטנדרטי לתוכנות מוזיקה';

  @override
  String get saveDraftTitle => 'שמור טיוטה';

  @override
  String get saveDraftSubtitle => 'פרויקט לעריכה חוזרת בטיוטות';

  @override
  String get projectSaved => 'הפרויקט נשמר';

  @override
  String exportedToLibrary(String format) {
    return '$format יוצא לספרייה';
  }

  @override
  String get share => 'שתף';

  @override
  String get refreshDrawingTitle => 'לנקות את הציור?';

  @override
  String get refreshDrawingBody => 'הציור יימחק. לא ניתן לבטל פעולה זו.';

  @override
  String get keepIt => 'השאר';

  @override
  String get clear => 'נקה';

  @override
  String get exitProjectTitle => 'יציאה מהפרויקט';

  @override
  String get exitProjectBody => 'הפרויקט שלך יישמר לפני היציאה.';

  @override
  String get stay => 'הישאר';

  @override
  String get saveAndExit => 'שמור וצא';

  @override
  String get instSoftKey => 'קלידים רכים';

  @override
  String get instMarimba => 'מרימבה';

  @override
  String get instWarmSynth => 'סינת׳ חם';

  @override
  String get instBells => 'פעמונים';

  @override
  String get instPluck => 'פלאק';

  @override
  String get instFlute => 'חליל';

  @override
  String get instStrings => 'כלי מיתר';

  @override
  String get instChime => 'צ׳יים';

  @override
  String get instBass => 'בס';

  @override
  String get instEightBit => '8-ביט';

  @override
  String get instSynthBass => 'בס סינת׳';

  @override
  String get instGuitar => 'גיטרה';

  @override
  String get instSaxophone => 'סקסופון';

  @override
  String get brushPen => 'עט';

  @override
  String get brushPencil => 'עיפרון';

  @override
  String get brushMarker => 'טוש';

  @override
  String get brushSpray => 'ספריי';

  @override
  String get brushDotted => 'מנוקד';

  @override
  String get brushPaintbrush => 'מכחול';

  @override
  String get sizeExtraSmall => 'דק מאוד';

  @override
  String get sizeSmall => 'דק';

  @override
  String get sizeMedium => 'בינוני';

  @override
  String get sizeLarge => 'עבה';

  @override
  String get sizeExtraLarge => 'עבה מאוד';

  @override
  String get sizeHuge => 'ענק';

  @override
  String get scalePentatonic => 'פנטטוני';

  @override
  String get scaleMajor => 'מז׳ור';

  @override
  String get scaleMinor => 'מינור';

  @override
  String get scaleBlues => 'בלוז';

  @override
  String get scaleChromatic => 'כרומטי';

  @override
  String get scaleMinorPentatonic => 'פנטטוני מינור';

  @override
  String get scaleHarmonicMinor => 'מינור הרמוני';

  @override
  String get scaleDorian => 'דורי';

  @override
  String get scalePhrygian => 'פריגי';

  @override
  String get scaleLydian => 'לידי';

  @override
  String get scaleMixolydian => 'מיקסולידי';

  @override
  String get tplMushroom => 'פטריית פופ';

  @override
  String get tplSaucer => 'צלחת מעופפת';

  @override
  String get tplSailboat => 'בריזת מפרשית';

  @override
  String get tplPixelArcade => 'ארקייד 8-ביט';

  @override
  String get tplSunsetWaves => 'גלי שקיעה';

  @override
  String get tplStarryChimes => 'פעמוני כוכבים';

  @override
  String get tplJazzCat => 'סקס חצות';

  @override
  String get tplPixelHeart => 'פעימת פיקסל';

  @override
  String get rateApp => 'דרג את האפליקציה';

  @override
  String get instMeow => 'מיאו';

  @override
  String get instKitty => 'חתלתול';

  @override
  String get instPurrBass => 'בס גרגור';

  @override
  String get tplMeowCat => 'חתול מיאו';

  @override
  String get tplPixelKitty => 'חתלתול פיקסל';
}
