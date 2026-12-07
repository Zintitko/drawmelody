import 'package:flutter/widgets.dart';

import '../data/services/built_in_templates.dart';
import '../domain/models/brush.dart';
import '../domain/models/instrument.dart';
import '../domain/models/scale.dart';
import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension InstrumentL10n on Instrument {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
        Instrument.meow => l10n.instMeow,
        Instrument.kitty => l10n.instKitty,
        Instrument.purrBass => l10n.instPurrBass,
        Instrument.softKey => l10n.instSoftKey,
        Instrument.marimba => l10n.instMarimba,
        Instrument.warmSynth => l10n.instWarmSynth,
        Instrument.bells => l10n.instBells,
        Instrument.pluck => l10n.instPluck,
        Instrument.flute => l10n.instFlute,
        Instrument.strings => l10n.instStrings,
        Instrument.chime => l10n.instChime,
        Instrument.bass => l10n.instBass,
        Instrument.eightBit => l10n.instEightBit,
        Instrument.electronicBass => l10n.instSynthBass,
        Instrument.guitar => l10n.instGuitar,
        Instrument.saxophone => l10n.instSaxophone,
      };
}

extension BrushTypeL10n on BrushType {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
        BrushType.pen => l10n.brushPen,
        BrushType.pencil => l10n.brushPencil,
        BrushType.marker => l10n.brushMarker,
        BrushType.spray => l10n.brushSpray,
        BrushType.dotted => l10n.brushDotted,
        BrushType.paintbrush => l10n.brushPaintbrush,
      };
}

extension BrushSizeL10n on BrushSize {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
        BrushSize.extraSmall => l10n.sizeExtraSmall,
        BrushSize.small => l10n.sizeSmall,
        BrushSize.medium => l10n.sizeMedium,
        BrushSize.large => l10n.sizeLarge,
        BrushSize.extraLarge => l10n.sizeExtraLarge,
        BrushSize.huge => l10n.sizeHuge,
      };
}

extension MusicalScaleL10n on MusicalScale {
  String localizedLabel(AppLocalizations l10n) => switch (this) {
        MusicalScale.pentatonic => l10n.scalePentatonic,
        MusicalScale.major => l10n.scaleMajor,
        MusicalScale.minor => l10n.scaleMinor,
        MusicalScale.blues => l10n.scaleBlues,
        MusicalScale.chromatic => l10n.scaleChromatic,
        MusicalScale.minorPentatonic => l10n.scaleMinorPentatonic,
        MusicalScale.harmonicMinor => l10n.scaleHarmonicMinor,
        MusicalScale.dorian => l10n.scaleDorian,
        MusicalScale.phrygian => l10n.scalePhrygian,
        MusicalScale.lydian => l10n.scaleLydian,
        MusicalScale.mixolydian => l10n.scaleMixolydian,
      };
}

extension MelodyTemplateL10n on MelodyTemplate {
  String localizedTitle(AppLocalizations l10n) => switch (id) {
        'tpl_meow_cat' => l10n.tplMeowCat,
        'tpl_pixel_kitty' => l10n.tplPixelKitty,
        'tpl_mushroom' => l10n.tplMushroom,
        'tpl_saucer' => l10n.tplSaucer,
        'tpl_sailboat' => l10n.tplSailboat,
        'tpl_pixel_arcade' => l10n.tplPixelArcade,
        'tpl_sunset_waves' => l10n.tplSunsetWaves,
        'tpl_starry_chimes' => l10n.tplStarryChimes,
        'tpl_jazz_cat' => l10n.tplJazzCat,
        'tpl_pixel_heart' => l10n.tplPixelHeart,
        _ => title,
      };
}
