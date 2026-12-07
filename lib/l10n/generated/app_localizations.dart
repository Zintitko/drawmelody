import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', '419'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Draw Cat Music: Meow Sounds'**
  String get appName;

  /// No description provided for @appShortName.
  ///
  /// In en, this message translates to:
  /// **'Draw Cat Music'**
  String get appShortName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Draw a cat, hear a meow melody'**
  String get appTagline;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Draw a melody'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Turn every stroke into sound.'**
  String get onboardingBody1;

  /// No description provided for @onboardingFeatureDraw.
  ///
  /// In en, this message translates to:
  /// **'Draw freely'**
  String get onboardingFeatureDraw;

  /// No description provided for @onboardingFeatureHear.
  ///
  /// In en, this message translates to:
  /// **'Hear it'**
  String get onboardingFeatureHear;

  /// No description provided for @onboardingFeatureFun.
  ///
  /// In en, this message translates to:
  /// **'Have fun'**
  String get onboardingFeatureFun;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Create your way'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Try flowing lines or playful pixels.'**
  String get onboardingBody2;

  /// No description provided for @onboardingFeatureSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch modes'**
  String get onboardingFeatureSwitch;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Pick a template, colors and instruments.'**
  String get onboardingBody3;

  /// No description provided for @onboardingFeatureTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get onboardingFeatureTemplates;

  /// No description provided for @onboardingFeatureColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get onboardingFeatureColors;

  /// No description provided for @onboardingFeatureInstruments.
  ///
  /// In en, this message translates to:
  /// **'Instruments'**
  String get onboardingFeatureInstruments;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get tabLibrary;

  /// No description provided for @tabDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get tabDrafts;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @startCreating.
  ///
  /// In en, this message translates to:
  /// **'Start Creating'**
  String get startCreating;

  /// No description provided for @modeLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get modeLine;

  /// No description provided for @modePixel.
  ///
  /// In en, this message translates to:
  /// **'Pixel'**
  String get modePixel;

  /// No description provided for @sectionTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get sectionTrend;

  /// No description provided for @sectionFunIdeas.
  ///
  /// In en, this message translates to:
  /// **'Fun Ideas'**
  String get sectionFunIdeas;

  /// No description provided for @newMelodyTitle.
  ///
  /// In en, this message translates to:
  /// **'New melody'**
  String get newMelodyTitle;

  /// No description provided for @newMelodySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a mode and an instrument for your first stroke'**
  String get newMelodySubtitle;

  /// No description provided for @startDrawing.
  ///
  /// In en, this message translates to:
  /// **'Start drawing'**
  String get startDrawing;

  /// No description provided for @bpmUnit.
  ///
  /// In en, this message translates to:
  /// **'{bpm} BPM'**
  String bpmUnit(int bpm);

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterAudioWav.
  ///
  /// In en, this message translates to:
  /// **'Audio (WAV)'**
  String get filterAudioWav;

  /// No description provided for @filterMidi.
  ///
  /// In en, this message translates to:
  /// **'MIDI'**
  String get filterMidi;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @noExportsTitle.
  ///
  /// In en, this message translates to:
  /// **'No exports yet'**
  String get noExportsTitle;

  /// No description provided for @noExportsBody.
  ///
  /// In en, this message translates to:
  /// **'Tap Export inside any drawing to save WAV audio or MIDI notes.'**
  String get noExportsBody;

  /// No description provided for @noDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'No drafts saved yet'**
  String get noDraftsTitle;

  /// No description provided for @noDraftsBody.
  ///
  /// In en, this message translates to:
  /// **'Start a new drawing from Home and save it to continue editing anytime.'**
  String get noDraftsBody;

  /// No description provided for @untitledMelody.
  ///
  /// In en, this message translates to:
  /// **'Untitled Melody'**
  String get untitledMelody;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose the language'**
  String get chooseLanguage;

  /// No description provided for @systemDefaultLanguage.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefaultLanguage;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @sectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get sectionSupport;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share app'**
  String get shareApp;

  /// No description provided for @shareAppText.
  ///
  /// In en, this message translates to:
  /// **'Draw a cat, hear a meow melody with Draw Cat Music: Meow Sounds!'**
  String get shareAppText;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'APP VERSION {version}'**
  String appVersion(String version);

  /// No description provided for @unlockFeatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock {feature}'**
  String unlockFeatureTitle(String feature);

  /// No description provided for @unlockFeatureBody.
  ///
  /// In en, this message translates to:
  /// **'Watch {total} short videos ({watched}/{total} completed) to unlock {feature} permanently.'**
  String unlockFeatureBody(int total, int watched, String feature);

  /// No description provided for @watchedProgress.
  ///
  /// In en, this message translates to:
  /// **'{watched} / {total} watched'**
  String watchedProgress(int watched, int total);

  /// No description provided for @loadingAd.
  ///
  /// In en, this message translates to:
  /// **'Loading Ad...'**
  String get loadingAd;

  /// No description provided for @watchShortVideoProgress.
  ///
  /// In en, this message translates to:
  /// **'Watch Short Video ({watched}/{total})'**
  String watchShortVideoProgress(int watched, int total);

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @rewardWatchFullVideo.
  ///
  /// In en, this message translates to:
  /// **'Watch the entire video to count toward unlocking. Try again when ready.'**
  String get rewardWatchFullVideo;

  /// No description provided for @rewardMobileOnly.
  ///
  /// In en, this message translates to:
  /// **'Rewarded ads are available on iOS and Android devices.'**
  String get rewardMobileOnly;

  /// No description provided for @rewardVideosRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Great! 1 more short video left to unlock.} other{Great! {count} more short videos left to unlock.}}'**
  String rewardVideosRemaining(int count);

  /// No description provided for @watchAdsToUnlockTooltip.
  ///
  /// In en, this message translates to:
  /// **'{feature} (Watch {total} ads to unlock)'**
  String watchAdsToUnlockTooltip(String feature, int total);

  /// No description provided for @exportButton.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportButton;

  /// No description provided for @wobblyLinesOn.
  ///
  /// In en, this message translates to:
  /// **'Wobbly lines: on'**
  String get wobblyLinesOn;

  /// No description provided for @wobblyLinesOff.
  ///
  /// In en, this message translates to:
  /// **'Wobbly lines: off'**
  String get wobblyLinesOff;

  /// No description provided for @gridOn.
  ///
  /// In en, this message translates to:
  /// **'Grid: on'**
  String get gridOn;

  /// No description provided for @gridOff.
  ///
  /// In en, this message translates to:
  /// **'Grid: off'**
  String get gridOff;

  /// No description provided for @drawTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Draw Type'**
  String get drawTypeTitle;

  /// No description provided for @lineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Freehand strokes'**
  String get lineSubtitle;

  /// No description provided for @pixelSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Playful cubes'**
  String get pixelSubtitle;

  /// No description provided for @backingBeatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backing Beats'**
  String get backingBeatsTitle;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @beatDrumKit.
  ///
  /// In en, this message translates to:
  /// **'Drum kit'**
  String get beatDrumKit;

  /// No description provided for @beatBass.
  ///
  /// In en, this message translates to:
  /// **'Bass'**
  String get beatBass;

  /// No description provided for @beatArpeggio.
  ///
  /// In en, this message translates to:
  /// **'Arpeggio'**
  String get beatArpeggio;

  /// No description provided for @drumLayers.
  ///
  /// In en, this message translates to:
  /// **'Drum Layers'**
  String get drumLayers;

  /// No description provided for @drumKick.
  ///
  /// In en, this message translates to:
  /// **'Kick'**
  String get drumKick;

  /// No description provided for @drumSnare.
  ///
  /// In en, this message translates to:
  /// **'Snare'**
  String get drumSnare;

  /// No description provided for @drumClap.
  ///
  /// In en, this message translates to:
  /// **'Clap'**
  String get drumClap;

  /// No description provided for @drumHiHat.
  ///
  /// In en, this message translates to:
  /// **'Hi-hat'**
  String get drumHiHat;

  /// No description provided for @drumHiHatEighths.
  ///
  /// In en, this message translates to:
  /// **'Hi-hat 8ths'**
  String get drumHiHatEighths;

  /// No description provided for @drumOpenHat.
  ///
  /// In en, this message translates to:
  /// **'Open hat'**
  String get drumOpenHat;

  /// No description provided for @drumTom.
  ///
  /// In en, this message translates to:
  /// **'Tom'**
  String get drumTom;

  /// No description provided for @keyTitle.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get keyTitle;

  /// No description provided for @musicalScaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Musical Scale'**
  String get musicalScaleTitle;

  /// No description provided for @scaleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Scale ({scale})'**
  String scaleTooltip(String scale);

  /// No description provided for @backgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get backgroundTitle;

  /// No description provided for @canvasBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Canvas Background'**
  String get canvasBackgroundTitle;

  /// No description provided for @noBackground.
  ///
  /// In en, this message translates to:
  /// **'No background'**
  String get noBackground;

  /// No description provided for @bgTabColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get bgTabColor;

  /// No description provided for @bgTabGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get bgTabGradient;

  /// No description provided for @bgTabPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get bgTabPhoto;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @backgroundNumber.
  ///
  /// In en, this message translates to:
  /// **'Background #{number}'**
  String backgroundNumber(int number);

  /// No description provided for @opacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get opacity;

  /// No description provided for @eraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get eraser;

  /// No description provided for @strokeSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Stroke Size'**
  String get strokeSizeTitle;

  /// No description provided for @strokeSizeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Stroke size: {size}'**
  String strokeSizeTooltip(String size);

  /// No description provided for @zoomReset.
  ///
  /// In en, this message translates to:
  /// **'{scale}x Reset'**
  String zoomReset(String scale);

  /// No description provided for @exportSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Export your little creation.'**
  String get exportSheetTitle;

  /// No description provided for @exportSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything is created on this device.'**
  String get exportSheetSubtitle;

  /// No description provided for @exportWavTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio recording (WAV)'**
  String get exportWavTitle;

  /// No description provided for @exportWavSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One loop + release tail (44.1 kHz)'**
  String get exportWavSubtitle;

  /// No description provided for @exportMidiTitle.
  ///
  /// In en, this message translates to:
  /// **'Music notes (MIDI)'**
  String get exportMidiTitle;

  /// No description provided for @exportMidiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Standard .mid file for DAWs'**
  String get exportMidiSubtitle;

  /// No description provided for @saveDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraftTitle;

  /// No description provided for @saveDraftSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reusable project in your Drafts tab'**
  String get saveDraftSubtitle;

  /// No description provided for @projectSaved.
  ///
  /// In en, this message translates to:
  /// **'Project saved'**
  String get projectSaved;

  /// No description provided for @exportedToLibrary.
  ///
  /// In en, this message translates to:
  /// **'{format} exported to Library'**
  String exportedToLibrary(String format);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @refreshDrawingTitle.
  ///
  /// In en, this message translates to:
  /// **'Refresh Drawing?'**
  String get refreshDrawingTitle;

  /// No description provided for @refreshDrawingBody.
  ///
  /// In en, this message translates to:
  /// **'Clear this drawing. This action cannot be undone.'**
  String get refreshDrawingBody;

  /// No description provided for @keepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep It'**
  String get keepIt;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @exitProjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit the project'**
  String get exitProjectTitle;

  /// No description provided for @exitProjectBody.
  ///
  /// In en, this message translates to:
  /// **'Your project will be saved before you leave this screen.'**
  String get exitProjectBody;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @saveAndExit.
  ///
  /// In en, this message translates to:
  /// **'Save & Exit'**
  String get saveAndExit;

  /// No description provided for @instSoftKey.
  ///
  /// In en, this message translates to:
  /// **'Soft Key'**
  String get instSoftKey;

  /// No description provided for @instMarimba.
  ///
  /// In en, this message translates to:
  /// **'Marimba'**
  String get instMarimba;

  /// No description provided for @instWarmSynth.
  ///
  /// In en, this message translates to:
  /// **'Warm Synth'**
  String get instWarmSynth;

  /// No description provided for @instBells.
  ///
  /// In en, this message translates to:
  /// **'Bells'**
  String get instBells;

  /// No description provided for @instPluck.
  ///
  /// In en, this message translates to:
  /// **'Pluck'**
  String get instPluck;

  /// No description provided for @instFlute.
  ///
  /// In en, this message translates to:
  /// **'Flute'**
  String get instFlute;

  /// No description provided for @instStrings.
  ///
  /// In en, this message translates to:
  /// **'Strings'**
  String get instStrings;

  /// No description provided for @instChime.
  ///
  /// In en, this message translates to:
  /// **'Chime'**
  String get instChime;

  /// No description provided for @instBass.
  ///
  /// In en, this message translates to:
  /// **'Bass'**
  String get instBass;

  /// No description provided for @instEightBit.
  ///
  /// In en, this message translates to:
  /// **'8-Bit'**
  String get instEightBit;

  /// No description provided for @instSynthBass.
  ///
  /// In en, this message translates to:
  /// **'Synth Bass'**
  String get instSynthBass;

  /// No description provided for @instGuitar.
  ///
  /// In en, this message translates to:
  /// **'Guitar'**
  String get instGuitar;

  /// No description provided for @instSaxophone.
  ///
  /// In en, this message translates to:
  /// **'Saxophone'**
  String get instSaxophone;

  /// No description provided for @brushPen.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get brushPen;

  /// No description provided for @brushPencil.
  ///
  /// In en, this message translates to:
  /// **'Pencil'**
  String get brushPencil;

  /// No description provided for @brushMarker.
  ///
  /// In en, this message translates to:
  /// **'Marker'**
  String get brushMarker;

  /// No description provided for @brushSpray.
  ///
  /// In en, this message translates to:
  /// **'Spray'**
  String get brushSpray;

  /// No description provided for @brushDotted.
  ///
  /// In en, this message translates to:
  /// **'Dotted'**
  String get brushDotted;

  /// No description provided for @brushPaintbrush.
  ///
  /// In en, this message translates to:
  /// **'Paintbrush'**
  String get brushPaintbrush;

  /// No description provided for @sizeExtraSmall.
  ///
  /// In en, this message translates to:
  /// **'Extra small'**
  String get sizeExtraSmall;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @sizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get sizeExtraLarge;

  /// No description provided for @sizeHuge.
  ///
  /// In en, this message translates to:
  /// **'Huge'**
  String get sizeHuge;

  /// No description provided for @scalePentatonic.
  ///
  /// In en, this message translates to:
  /// **'Pentatonic'**
  String get scalePentatonic;

  /// No description provided for @scaleMajor.
  ///
  /// In en, this message translates to:
  /// **'Major'**
  String get scaleMajor;

  /// No description provided for @scaleMinor.
  ///
  /// In en, this message translates to:
  /// **'Minor'**
  String get scaleMinor;

  /// No description provided for @scaleBlues.
  ///
  /// In en, this message translates to:
  /// **'Blues'**
  String get scaleBlues;

  /// No description provided for @scaleChromatic.
  ///
  /// In en, this message translates to:
  /// **'Chromatic'**
  String get scaleChromatic;

  /// No description provided for @scaleMinorPentatonic.
  ///
  /// In en, this message translates to:
  /// **'Minor Pentatonic'**
  String get scaleMinorPentatonic;

  /// No description provided for @scaleHarmonicMinor.
  ///
  /// In en, this message translates to:
  /// **'Harmonic Minor'**
  String get scaleHarmonicMinor;

  /// No description provided for @scaleDorian.
  ///
  /// In en, this message translates to:
  /// **'Dorian'**
  String get scaleDorian;

  /// No description provided for @scalePhrygian.
  ///
  /// In en, this message translates to:
  /// **'Phrygian'**
  String get scalePhrygian;

  /// No description provided for @scaleLydian.
  ///
  /// In en, this message translates to:
  /// **'Lydian'**
  String get scaleLydian;

  /// No description provided for @scaleMixolydian.
  ///
  /// In en, this message translates to:
  /// **'Mixolydian'**
  String get scaleMixolydian;

  /// No description provided for @tplMushroom.
  ///
  /// In en, this message translates to:
  /// **'Mushroom Pop'**
  String get tplMushroom;

  /// No description provided for @tplSaucer.
  ///
  /// In en, this message translates to:
  /// **'Flying Saucer'**
  String get tplSaucer;

  /// No description provided for @tplSailboat.
  ///
  /// In en, this message translates to:
  /// **'Sailboat Breeze'**
  String get tplSailboat;

  /// No description provided for @tplPixelArcade.
  ///
  /// In en, this message translates to:
  /// **'8-Bit Arcade'**
  String get tplPixelArcade;

  /// No description provided for @tplSunsetWaves.
  ///
  /// In en, this message translates to:
  /// **'Sunset Waves'**
  String get tplSunsetWaves;

  /// No description provided for @tplStarryChimes.
  ///
  /// In en, this message translates to:
  /// **'Starry Chimes'**
  String get tplStarryChimes;

  /// No description provided for @tplJazzCat.
  ///
  /// In en, this message translates to:
  /// **'Midnight Sax'**
  String get tplJazzCat;

  /// No description provided for @tplPixelHeart.
  ///
  /// In en, this message translates to:
  /// **'Pixel Heartbeat'**
  String get tplPixelHeart;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get rateApp;

  /// No description provided for @instMeow.
  ///
  /// In en, this message translates to:
  /// **'Meow'**
  String get instMeow;

  /// No description provided for @instKitty.
  ///
  /// In en, this message translates to:
  /// **'Kitty'**
  String get instKitty;

  /// No description provided for @instPurrBass.
  ///
  /// In en, this message translates to:
  /// **'Purr Bass'**
  String get instPurrBass;

  /// No description provided for @tplMeowCat.
  ///
  /// In en, this message translates to:
  /// **'Meow Cat'**
  String get tplMeowCat;

  /// No description provided for @tplPixelKitty.
  ///
  /// In en, this message translates to:
  /// **'Pixel Kitty'**
  String get tplPixelKitty;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'he',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
