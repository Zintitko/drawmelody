// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Sonidos Miau';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Dibuja un gato y escucha música miau';

  @override
  String get skip => 'Omitir';

  @override
  String get next => 'Siguiente';

  @override
  String get getStarted => 'Empezar';

  @override
  String get onboardingTitle1 => 'Dibuja una melodía';

  @override
  String get onboardingBody1 => 'Convierte cada trazo en sonido.';

  @override
  String get onboardingFeatureDraw => 'Dibuja libremente';

  @override
  String get onboardingFeatureHear => 'Escúchalo';

  @override
  String get onboardingFeatureFun => 'Diviértete';

  @override
  String get onboardingTitle2 => 'Crea a tu manera';

  @override
  String get onboardingBody2 => 'Prueba líneas fluidas o píxeles divertidos.';

  @override
  String get onboardingFeatureSwitch => 'Cambiar modo';

  @override
  String get onboardingTitle3 => 'Hazlo tuyo';

  @override
  String get onboardingBody3 => 'Elige una plantilla, colores e instrumentos.';

  @override
  String get onboardingFeatureTemplates => 'Plantillas';

  @override
  String get onboardingFeatureColors => 'Colores';

  @override
  String get onboardingFeatureInstruments => 'Instrumentos';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabLibrary => 'Biblioteca';

  @override
  String get tabDrafts => 'Borradores';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get startCreating => 'Empieza a crear';

  @override
  String get modeLine => 'Línea';

  @override
  String get modePixel => 'Píxel';

  @override
  String get sectionTrend => 'Tendencias';

  @override
  String get sectionFunIdeas => 'Ideas divertidas';

  @override
  String get newMelodyTitle => 'Nueva melodía';

  @override
  String get newMelodySubtitle =>
      'Elige un modo y un instrumento para tu primer trazo';

  @override
  String get startDrawing => 'Empezar a dibujar';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Todo';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count elementos';
  }

  @override
  String get noExportsTitle => 'Aún no hay exportaciones';

  @override
  String get noExportsBody =>
      'Pulsa Exportar en cualquier dibujo para guardar audio WAV o notas MIDI.';

  @override
  String get noDraftsTitle => 'Aún no hay borradores';

  @override
  String get noDraftsBody =>
      'Empieza un dibujo nuevo desde Inicio y guárdalo para seguir editándolo.';

  @override
  String get untitledMelody => 'Melodía sin título';

  @override
  String get sectionGeneral => 'General';

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Elige el idioma';

  @override
  String get systemDefaultLanguage => 'Idioma del sistema';

  @override
  String get apply => 'Aplicar';

  @override
  String get sectionSupport => 'Soporte';

  @override
  String get shareApp => 'Compartir app';

  @override
  String get shareAppText =>
      '¡Dibuja un gato y escucha música miau con Draw Cat Music: Sonidos Miau!';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String appVersion(String version) {
    return 'VERSIÓN DE LA APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Desbloquear $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Mira $total vídeos cortos ($watched/$total completados) para desbloquear $feature para siempre.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total vistos';
  }

  @override
  String get loadingAd => 'Cargando anuncio...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Ver vídeo corto ($watched/$total)';
  }

  @override
  String get notNow => 'Ahora no';

  @override
  String get rewardWatchFullVideo =>
      'Mira el vídeo completo para que cuente. Inténtalo de nuevo cuando estés listo.';

  @override
  String get rewardMobileOnly =>
      'Los anuncios recompensados solo están disponibles en iOS y Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Genial! Faltan $count vídeos cortos para desbloquear.',
      one: '¡Genial! Solo falta 1 vídeo corto para desbloquear.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Mira $total anuncios para desbloquear)';
  }

  @override
  String get exportButton => 'Exportar';

  @override
  String get wobblyLinesOn => 'Líneas animadas: activadas';

  @override
  String get wobblyLinesOff => 'Líneas animadas: desactivadas';

  @override
  String get gridOn => 'Cuadrícula: activada';

  @override
  String get gridOff => 'Cuadrícula: desactivada';

  @override
  String get drawTypeTitle => 'Tipo de dibujo';

  @override
  String get lineSubtitle => 'Trazos a mano alzada';

  @override
  String get pixelSubtitle => 'Cubos divertidos';

  @override
  String get backingBeatsTitle => 'Ritmos de fondo';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get beatDrumKit => 'Batería';

  @override
  String get beatBass => 'Bajo';

  @override
  String get beatArpeggio => 'Arpegio';

  @override
  String get drumLayers => 'Capas de batería';

  @override
  String get drumKick => 'Bombo';

  @override
  String get drumSnare => 'Caja';

  @override
  String get drumClap => 'Palmas';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat corcheas';

  @override
  String get drumOpenHat => 'Hi-hat abierto';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonalidad';

  @override
  String get musicalScaleTitle => 'Escala musical';

  @override
  String scaleTooltip(String scale) {
    return 'Escala ($scale)';
  }

  @override
  String get backgroundTitle => 'Fondo';

  @override
  String get canvasBackgroundTitle => 'Fondo del lienzo';

  @override
  String get noBackground => 'Sin fondo';

  @override
  String get bgTabColor => 'Color';

  @override
  String get bgTabGradient => 'Degradado';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galería';

  @override
  String backgroundNumber(int number) {
    return 'Fondo #$number';
  }

  @override
  String get opacity => 'Opacidad';

  @override
  String get eraser => 'Borrador';

  @override
  String get strokeSizeTitle => 'Grosor del trazo';

  @override
  String strokeSizeTooltip(String size) {
    return 'Grosor: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Restablecer';
  }

  @override
  String get exportSheetTitle => 'Exporta tu pequeña creación.';

  @override
  String get exportSheetSubtitle =>
      'Todo se crea localmente en tu dispositivo.';

  @override
  String get exportWavTitle => 'Grabación de audio (WAV)';

  @override
  String get exportWavSubtitle => 'Un bucle + cola de reverberación (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Notas musicales (MIDI)';

  @override
  String get exportMidiSubtitle => 'Archivo .mid estándar para DAW';

  @override
  String get saveDraftTitle => 'Guardar borrador';

  @override
  String get saveDraftSubtitle =>
      'Proyecto reutilizable en la pestaña Borradores';

  @override
  String get projectSaved => 'Proyecto guardado';

  @override
  String exportedToLibrary(String format) {
    return '$format exportado a la Biblioteca';
  }

  @override
  String get share => 'Compartir';

  @override
  String get refreshDrawingTitle => '¿Reiniciar dibujo?';

  @override
  String get refreshDrawingBody =>
      'Se borrará este dibujo. Esta acción no se puede deshacer.';

  @override
  String get keepIt => 'Conservar';

  @override
  String get clear => 'Borrar';

  @override
  String get exitProjectTitle => 'Salir del proyecto';

  @override
  String get exitProjectBody =>
      'Tu proyecto se guardará antes de salir de esta pantalla.';

  @override
  String get stay => 'Quedarse';

  @override
  String get saveAndExit => 'Guardar y salir';

  @override
  String get instSoftKey => 'Teclado suave';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Sinte cálido';

  @override
  String get instBells => 'Campanas';

  @override
  String get instPluck => 'Punteo';

  @override
  String get instFlute => 'Flauta';

  @override
  String get instStrings => 'Cuerdas';

  @override
  String get instChime => 'Carillón';

  @override
  String get instBass => 'Bajo';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Bajo sinte';

  @override
  String get instGuitar => 'Guitarra';

  @override
  String get instSaxophone => 'Saxofón';

  @override
  String get brushPen => 'Pluma';

  @override
  String get brushPencil => 'Lápiz';

  @override
  String get brushMarker => 'Rotulador';

  @override
  String get brushSpray => 'Aerosol';

  @override
  String get brushDotted => 'Punteado';

  @override
  String get brushPaintbrush => 'Pincel';

  @override
  String get sizeExtraSmall => 'Muy pequeño';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Muy grande';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get scalePentatonic => 'Pentatónica';

  @override
  String get scaleMajor => 'Mayor';

  @override
  String get scaleMinor => 'Menor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Cromática';

  @override
  String get scaleMinorPentatonic => 'Pentatónica menor';

  @override
  String get scaleHarmonicMinor => 'Menor armónica';

  @override
  String get scaleDorian => 'Dórica';

  @override
  String get scalePhrygian => 'Frigia';

  @override
  String get scaleLydian => 'Lidia';

  @override
  String get scaleMixolydian => 'Mixolidia';

  @override
  String get tplMushroom => 'Hongo Pop';

  @override
  String get tplSaucer => 'Platillo Volador';

  @override
  String get tplSailboat => 'Brisa en Velero';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Olas al Atardecer';

  @override
  String get tplStarryChimes => 'Campanas Estelares';

  @override
  String get tplJazzCat => 'Sax de Medianoche';

  @override
  String get tplPixelHeart => 'Latido Píxel';

  @override
  String get rateApp => 'Valorar app';

  @override
  String get instMeow => 'Miau';

  @override
  String get instKitty => 'Gatito';

  @override
  String get instPurrBass => 'Bajo Ronroneo';

  @override
  String get tplMeowCat => 'Gato Miau';

  @override
  String get tplPixelKitty => 'Gatito Píxel';
}

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');

  @override
  String get appName => 'Draw Cat Music: Sonidos Miau';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Dibuja un gato y oye una melodía miau';

  @override
  String get skip => 'Omitir';

  @override
  String get next => 'Siguiente';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get onboardingTitle1 => 'Dibuja una melodía';

  @override
  String get onboardingBody1 => 'Convierte cada trazo en sonido.';

  @override
  String get onboardingFeatureDraw => 'Dibuja libremente';

  @override
  String get onboardingFeatureHear => 'Escúchalo';

  @override
  String get onboardingFeatureFun => 'Diviértete';

  @override
  String get onboardingTitle2 => 'Crea a tu manera';

  @override
  String get onboardingBody2 => 'Prueba líneas fluidas o píxeles divertidos.';

  @override
  String get onboardingFeatureSwitch => 'Cambiar modo';

  @override
  String get onboardingTitle3 => 'Hazlo tuyo';

  @override
  String get onboardingBody3 => 'Elige una plantilla, colores e instrumentos.';

  @override
  String get onboardingFeatureTemplates => 'Plantillas';

  @override
  String get onboardingFeatureColors => 'Colores';

  @override
  String get onboardingFeatureInstruments => 'Instrumentos';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabLibrary => 'Biblioteca';

  @override
  String get tabDrafts => 'Borradores';

  @override
  String get tabSettings => 'Configuración';

  @override
  String get startCreating => 'Comienza a crear';

  @override
  String get modeLine => 'Línea';

  @override
  String get modePixel => 'Píxel';

  @override
  String get sectionTrend => 'Tendencias';

  @override
  String get sectionFunIdeas => 'Ideas divertidas';

  @override
  String get newMelodyTitle => 'Nueva melodía';

  @override
  String get newMelodySubtitle =>
      'Elige un modo y un instrumento para tu primer trazo';

  @override
  String get startDrawing => 'Comenzar a dibujar';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Todo';

  @override
  String get filterAudioWav => 'Audio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count elementos';
  }

  @override
  String get noExportsTitle => 'Aún no hay exportaciones';

  @override
  String get noExportsBody =>
      'Toca Exportar en cualquier dibujo para guardar audio WAV o notas MIDI.';

  @override
  String get noDraftsTitle => 'Aún no hay borradores';

  @override
  String get noDraftsBody =>
      'Empieza un dibujo nuevo desde Inicio y guárdalo para seguir editándolo.';

  @override
  String get untitledMelody => 'Melodía sin título';

  @override
  String get sectionGeneral => 'General';

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Elige el idioma';

  @override
  String get systemDefaultLanguage => 'Idioma del sistema';

  @override
  String get apply => 'Aplicar';

  @override
  String get sectionSupport => 'Soporte';

  @override
  String get shareApp => 'Compartir app';

  @override
  String get shareAppText =>
      '¡Dibuja un gato y crea melodías miau con Draw Cat Music: Sonidos Miau!';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String appVersion(String version) {
    return 'VERSIÓN DE LA APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Desbloquear $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Mira $total videos cortos ($watched/$total completados) para desbloquear $feature para siempre.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total vistos';
  }

  @override
  String get loadingAd => 'Cargando anuncio...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Ver video corto ($watched/$total)';
  }

  @override
  String get notNow => 'Ahora no';

  @override
  String get rewardWatchFullVideo =>
      'Mira el video completo para que cuente. Inténtalo de nuevo cuando quieras.';

  @override
  String get rewardMobileOnly =>
      'Los anuncios recompensados solo están disponibles en iOS y Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Genial! Faltan $count videos cortos para desbloquear.',
      one: '¡Genial! Falta 1 video corto para desbloquear.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Mira $total anuncios para desbloquear)';
  }

  @override
  String get exportButton => 'Exportar';

  @override
  String get wobblyLinesOn => 'Líneas animadas: activadas';

  @override
  String get wobblyLinesOff => 'Líneas animadas: desactivadas';

  @override
  String get gridOn => 'Cuadrícula: activada';

  @override
  String get gridOff => 'Cuadrícula: desactivada';

  @override
  String get drawTypeTitle => 'Tipo de dibujo';

  @override
  String get lineSubtitle => 'Trazos a mano alzada';

  @override
  String get pixelSubtitle => 'Cubos divertidos';

  @override
  String get backingBeatsTitle => 'Ritmos de fondo';

  @override
  String get clearAll => 'Borrar todo';

  @override
  String get beatDrumKit => 'Batería';

  @override
  String get beatBass => 'Bajo';

  @override
  String get beatArpeggio => 'Arpegio';

  @override
  String get drumLayers => 'Capas de batería';

  @override
  String get drumKick => 'Bombo';

  @override
  String get drumSnare => 'Tarola';

  @override
  String get drumClap => 'Palmas';

  @override
  String get drumHiHat => 'Hi-hat';

  @override
  String get drumHiHatEighths => 'Hi-hat corcheas';

  @override
  String get drumOpenHat => 'Hi-hat abierto';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tonalidad';

  @override
  String get musicalScaleTitle => 'Escala musical';

  @override
  String scaleTooltip(String scale) {
    return 'Escala ($scale)';
  }

  @override
  String get backgroundTitle => 'Fondo';

  @override
  String get canvasBackgroundTitle => 'Fondo del lienzo';

  @override
  String get noBackground => 'Sin fondo';

  @override
  String get bgTabColor => 'Color';

  @override
  String get bgTabGradient => 'Degradado';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galería';

  @override
  String backgroundNumber(int number) {
    return 'Fondo #$number';
  }

  @override
  String get opacity => 'Opacidad';

  @override
  String get eraser => 'Borrador';

  @override
  String get strokeSizeTitle => 'Grosor del trazo';

  @override
  String strokeSizeTooltip(String size) {
    return 'Grosor: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Restablecer';
  }

  @override
  String get exportSheetTitle => 'Exporta tu pequeña creación.';

  @override
  String get exportSheetSubtitle =>
      'Todo se crea localmente en tu dispositivo.';

  @override
  String get exportWavTitle => 'Grabación de audio (WAV)';

  @override
  String get exportWavSubtitle => 'Un bucle + cola de reverberación (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Notas musicales (MIDI)';

  @override
  String get exportMidiSubtitle => 'Archivo .mid estándar para DAW';

  @override
  String get saveDraftTitle => 'Guardar borrador';

  @override
  String get saveDraftSubtitle =>
      'Proyecto reutilizable en la pestaña Borradores';

  @override
  String get projectSaved => 'Proyecto guardado';

  @override
  String exportedToLibrary(String format) {
    return '$format exportado a la Biblioteca';
  }

  @override
  String get share => 'Compartir';

  @override
  String get refreshDrawingTitle => '¿Reiniciar dibujo?';

  @override
  String get refreshDrawingBody =>
      'Se borrará este dibujo. Esta acción no se puede deshacer.';

  @override
  String get keepIt => 'Conservar';

  @override
  String get clear => 'Borrar';

  @override
  String get exitProjectTitle => 'Salir del proyecto';

  @override
  String get exitProjectBody =>
      'Tu proyecto se guardará antes de salir de esta pantalla.';

  @override
  String get stay => 'Quedarse';

  @override
  String get saveAndExit => 'Guardar y salir';

  @override
  String get instSoftKey => 'Teclado suave';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Sinte cálido';

  @override
  String get instBells => 'Campanas';

  @override
  String get instPluck => 'Punteo';

  @override
  String get instFlute => 'Flauta';

  @override
  String get instStrings => 'Cuerdas';

  @override
  String get instChime => 'Carillón';

  @override
  String get instBass => 'Bajo';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Bajo sinte';

  @override
  String get instGuitar => 'Guitarra';

  @override
  String get instSaxophone => 'Saxofón';

  @override
  String get brushPen => 'Pluma';

  @override
  String get brushPencil => 'Lápiz';

  @override
  String get brushMarker => 'Marcador';

  @override
  String get brushSpray => 'Aerosol';

  @override
  String get brushDotted => 'Punteado';

  @override
  String get brushPaintbrush => 'Pincel';

  @override
  String get sizeExtraSmall => 'Muy pequeño';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Muy grande';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get scalePentatonic => 'Pentatónica';

  @override
  String get scaleMajor => 'Mayor';

  @override
  String get scaleMinor => 'Menor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Cromática';

  @override
  String get scaleMinorPentatonic => 'Pentatónica menor';

  @override
  String get scaleHarmonicMinor => 'Menor armónica';

  @override
  String get scaleDorian => 'Dórica';

  @override
  String get scalePhrygian => 'Frigia';

  @override
  String get scaleLydian => 'Lidia';

  @override
  String get scaleMixolydian => 'Mixolidia';

  @override
  String get tplMushroom => 'Hongo Pop';

  @override
  String get tplSaucer => 'Ovni Espacial';

  @override
  String get tplSailboat => 'Brisa en Velero';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Olas al Atardecer';

  @override
  String get tplStarryChimes => 'Campanas Estelares';

  @override
  String get tplJazzCat => 'Sax de Medianoche';

  @override
  String get tplPixelHeart => 'Latido Píxel';

  @override
  String get rateApp => 'Calificar app';

  @override
  String get instMeow => 'Miau';

  @override
  String get instKitty => 'Gatito';

  @override
  String get instPurrBass => 'Bajo Ronroneo';

  @override
  String get tplMeowCat => 'Gato Miau';

  @override
  String get tplPixelKitty => 'Gatito Píxel';
}
