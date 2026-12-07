// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Draw Cat Music: Sons de Miau';

  @override
  String get appShortName => 'Draw Cat Music';

  @override
  String get appTagline => 'Desenhe um gato, ouça música miau';

  @override
  String get skip => 'Pular';

  @override
  String get next => 'Próximo';

  @override
  String get getStarted => 'Começar';

  @override
  String get onboardingTitle1 => 'Desenhe uma melodia';

  @override
  String get onboardingBody1 => 'Transforme cada traço em som.';

  @override
  String get onboardingFeatureDraw => 'Desenhe livre';

  @override
  String get onboardingFeatureHear => 'Ouça na hora';

  @override
  String get onboardingFeatureFun => 'Divirta-se';

  @override
  String get onboardingTitle2 => 'Crie do seu jeito';

  @override
  String get onboardingBody2 =>
      'Experimente linhas fluidas ou pixels divertidos.';

  @override
  String get onboardingFeatureSwitch => 'Trocar modos';

  @override
  String get onboardingTitle3 => 'Deixe com a sua cara';

  @override
  String get onboardingBody3 => 'Escolha um modelo, cores e instrumentos.';

  @override
  String get onboardingFeatureTemplates => 'Modelos';

  @override
  String get onboardingFeatureColors => 'Cores';

  @override
  String get onboardingFeatureInstruments => 'Instrumentos';

  @override
  String get tabHome => 'Início';

  @override
  String get tabLibrary => 'Biblioteca';

  @override
  String get tabDrafts => 'Rascunhos';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get startCreating => 'Comece a criar';

  @override
  String get modeLine => 'Linha';

  @override
  String get modePixel => 'Pixel';

  @override
  String get sectionTrend => 'Em alta';

  @override
  String get sectionFunIdeas => 'Ideias criativas';

  @override
  String get newMelodyTitle => 'Nova melodia';

  @override
  String get newMelodySubtitle =>
      'Escolha um modo e um instrumento para seu primeiro traço';

  @override
  String get startDrawing => 'Começar a desenhar';

  @override
  String bpmUnit(int bpm) {
    return '$bpm BPM';
  }

  @override
  String get filterAll => 'Todos';

  @override
  String get filterAudioWav => 'Áudio (WAV)';

  @override
  String get filterMidi => 'MIDI';

  @override
  String itemsCount(int count) {
    return '$count itens';
  }

  @override
  String get noExportsTitle => 'Nenhuma exportação ainda';

  @override
  String get noExportsBody =>
      'Toque em Exportar em qualquer desenho para salvar áudio WAV ou notas MIDI.';

  @override
  String get noDraftsTitle => 'Nenhum rascunho salvo';

  @override
  String get noDraftsBody =>
      'Inicie um novo desenho no Início e salve para continuar editando depois.';

  @override
  String get untitledMelody => 'Melodia sem título';

  @override
  String get sectionGeneral => 'Geral';

  @override
  String get language => 'Idioma';

  @override
  String get chooseLanguage => 'Escolha o idioma';

  @override
  String get systemDefaultLanguage => 'Padrão do sistema';

  @override
  String get apply => 'Aplicar';

  @override
  String get sectionSupport => 'Suporte';

  @override
  String get shareApp => 'Compartilhar app';

  @override
  String get shareAppText =>
      'Desenhe um gato e crie músicas miau com Draw Cat Music: Sons de Miau!';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String appVersion(String version) {
    return 'VERSÃO DO APP $version';
  }

  @override
  String unlockFeatureTitle(String feature) {
    return 'Desbloquear $feature';
  }

  @override
  String unlockFeatureBody(int total, int watched, String feature) {
    return 'Assista a $total vídeos curtos ($watched/$total concluídos) para desbloquear $feature para sempre.';
  }

  @override
  String watchedProgress(int watched, int total) {
    return '$watched / $total assistidos';
  }

  @override
  String get loadingAd => 'Carregando anúncio...';

  @override
  String watchShortVideoProgress(int watched, int total) {
    return 'Ver vídeo curto ($watched/$total)';
  }

  @override
  String get notNow => 'Agora não';

  @override
  String get rewardWatchFullVideo =>
      'Assista ao vídeo inteiro para contar no desbloqueio. Tente novamente quando quiser.';

  @override
  String get rewardMobileOnly =>
      'Anúncios premiados estão disponíveis em dispositivos iOS e Android.';

  @override
  String rewardVideosRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ótimo! Faltam $count vídeos curtos para desbloquear.',
      one: 'Ótimo! Falta apenas 1 vídeo curto para desbloquear.',
    );
    return '$_temp0';
  }

  @override
  String watchAdsToUnlockTooltip(String feature, int total) {
    return '$feature (Assista a $total anúncios para desbloquear)';
  }

  @override
  String get exportButton => 'Exportar';

  @override
  String get wobblyLinesOn => 'Linhas vibrantes: ligado';

  @override
  String get wobblyLinesOff => 'Linhas vibrantes: desligado';

  @override
  String get gridOn => 'Grade: ligada';

  @override
  String get gridOff => 'Grade: desligada';

  @override
  String get drawTypeTitle => 'Tipo de desenho';

  @override
  String get lineSubtitle => 'Traços à mão livre';

  @override
  String get pixelSubtitle => 'Cubos divertidos';

  @override
  String get backingBeatsTitle => 'Batidas de fundo';

  @override
  String get clearAll => 'Limpar tudo';

  @override
  String get beatDrumKit => 'Bateria';

  @override
  String get beatBass => 'Baixo';

  @override
  String get beatArpeggio => 'Arpejo';

  @override
  String get drumLayers => 'Camadas de bateria';

  @override
  String get drumKick => 'Bumbo';

  @override
  String get drumSnare => 'Caixa';

  @override
  String get drumClap => 'Palmas';

  @override
  String get drumHiHat => 'Chimbal';

  @override
  String get drumHiHatEighths => 'Chimbal colcheias';

  @override
  String get drumOpenHat => 'Chimbal aberto';

  @override
  String get drumTom => 'Tom';

  @override
  String get keyTitle => 'Tom';

  @override
  String get musicalScaleTitle => 'Escala musical';

  @override
  String scaleTooltip(String scale) {
    return 'Escala ($scale)';
  }

  @override
  String get backgroundTitle => 'Fundo';

  @override
  String get canvasBackgroundTitle => 'Fundo da tela';

  @override
  String get noBackground => 'Sem fundo';

  @override
  String get bgTabColor => 'Cor';

  @override
  String get bgTabGradient => 'Gradiente';

  @override
  String get bgTabPhoto => 'Foto';

  @override
  String get gallery => 'Galeria';

  @override
  String backgroundNumber(int number) {
    return 'Fundo #$number';
  }

  @override
  String get opacity => 'Opacidade';

  @override
  String get eraser => 'Borracha';

  @override
  String get strokeSizeTitle => 'Espessura do traço';

  @override
  String strokeSizeTooltip(String size) {
    return 'Espessura: $size';
  }

  @override
  String zoomReset(String scale) {
    return '${scale}x Redefinir';
  }

  @override
  String get exportSheetTitle => 'Exporte sua criação.';

  @override
  String get exportSheetSubtitle => 'Tudo é gerado no seu dispositivo.';

  @override
  String get exportWavTitle => 'Gravação de áudio (WAV)';

  @override
  String get exportWavSubtitle => 'Um loop + cauda de som (44,1 kHz)';

  @override
  String get exportMidiTitle => 'Notas musicais (MIDI)';

  @override
  String get exportMidiSubtitle => 'Arquivo .mid padrão para DAWs';

  @override
  String get saveDraftTitle => 'Salvar rascunho';

  @override
  String get saveDraftSubtitle => 'Projeto reutilizável na aba Rascunhos';

  @override
  String get projectSaved => 'Projeto salvo';

  @override
  String exportedToLibrary(String format) {
    return '$format exportado para a Biblioteca';
  }

  @override
  String get share => 'Compartilhar';

  @override
  String get refreshDrawingTitle => 'Limpar desenho?';

  @override
  String get refreshDrawingBody =>
      'Isso apagará este desenho. Esta ação não pode ser desfeita.';

  @override
  String get keepIt => 'Manter';

  @override
  String get clear => 'Limpar';

  @override
  String get exitProjectTitle => 'Sair do projeto';

  @override
  String get exitProjectBody =>
      'Seu projeto será salvo antes de sair desta tela.';

  @override
  String get stay => 'Ficar';

  @override
  String get saveAndExit => 'Salvar e sair';

  @override
  String get instSoftKey => 'Teclado suave';

  @override
  String get instMarimba => 'Marimba';

  @override
  String get instWarmSynth => 'Synth quente';

  @override
  String get instBells => 'Sinos';

  @override
  String get instPluck => 'Dedilhado';

  @override
  String get instFlute => 'Flauta';

  @override
  String get instStrings => 'Cordas';

  @override
  String get instChime => 'Carrilhão';

  @override
  String get instBass => 'Baixo';

  @override
  String get instEightBit => '8-Bit';

  @override
  String get instSynthBass => 'Baixo Synth';

  @override
  String get instGuitar => 'Violão';

  @override
  String get instSaxophone => 'Saxofone';

  @override
  String get brushPen => 'Caneta';

  @override
  String get brushPencil => 'Lápis';

  @override
  String get brushMarker => 'Marcador';

  @override
  String get brushSpray => 'Spray';

  @override
  String get brushDotted => 'Pontilhado';

  @override
  String get brushPaintbrush => 'Pincel';

  @override
  String get sizeExtraSmall => 'Muito fino';

  @override
  String get sizeSmall => 'Fino';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeLarge => 'Grosso';

  @override
  String get sizeExtraLarge => 'Muito grosso';

  @override
  String get sizeHuge => 'Enorme';

  @override
  String get scalePentatonic => 'Pentatônica';

  @override
  String get scaleMajor => 'Maior';

  @override
  String get scaleMinor => 'Menor';

  @override
  String get scaleBlues => 'Blues';

  @override
  String get scaleChromatic => 'Cromática';

  @override
  String get scaleMinorPentatonic => 'Pentatônica menor';

  @override
  String get scaleHarmonicMinor => 'Menor harmônica';

  @override
  String get scaleDorian => 'Dórica';

  @override
  String get scalePhrygian => 'Frígia';

  @override
  String get scaleLydian => 'Lídia';

  @override
  String get scaleMixolydian => 'Mixolídia';

  @override
  String get tplMushroom => 'Cogumelo Pop';

  @override
  String get tplSaucer => 'Disco Voador';

  @override
  String get tplSailboat => 'Brisa no Veleiro';

  @override
  String get tplPixelArcade => 'Arcade 8-Bit';

  @override
  String get tplSunsetWaves => 'Ondas do Pôr do Sol';

  @override
  String get tplStarryChimes => 'Sinos Estelares';

  @override
  String get tplJazzCat => 'Sax da Meia-Noite';

  @override
  String get tplPixelHeart => 'Batida Pixel';

  @override
  String get rateApp => 'Avaliar app';

  @override
  String get instMeow => 'Miau';

  @override
  String get instKitty => 'Gatinho';

  @override
  String get instPurrBass => 'Grave Ronrom';

  @override
  String get tplMeowCat => 'Gato Miau';

  @override
  String get tplPixelKitty => 'Gatinho Pixel';
}
