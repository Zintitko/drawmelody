import 'dart:ui';

enum Wave {
  meow,
  kitty,
  purrBass,
  keys,
  pluck,
  bells,
  marimba,
  flute,
  detunedTri,
  chime,
  bass,
  square,
  subBass,
  guitar,
  reed,
}

enum Instrument {
  meow(
    jsonName: 'MEOW',
    label: 'Meow',
    colorValue: 0xFFFF964F,
    wave: Wave.meow,
    cutoffHz: 4600.0,
    gain: 1.22,
    attack: 0.012,
    decay: 1.45,
    iconAsset: 'assets/images/instruments/img_dm_inst_meow.png',
    midiProgram: 85,
  ),
  kitty(
    jsonName: 'KITTY',
    label: 'Kitty',
    colorValue: 0xFFFF7EB6,
    wave: Wave.kitty,
    cutoffHz: 5200.0,
    gain: 1.18,
    attack: 0.008,
    decay: 1.15,
    iconAsset: 'assets/images/instruments/img_dm_inst_kitty.png',
    midiProgram: 54,
  ),
  purrBass(
    jsonName: 'PURR_BASS',
    label: 'Purr Bass',
    colorValue: 0xFF7C6CF6,
    wave: Wave.purrBass,
    cutoffHz: 1550.0,
    gain: 1.18,
    attack: 0.014,
    decay: 1.35,
    iconAsset: 'assets/images/instruments/img_dm_inst_purr.png',
    midiProgram: 39,
  ),
  softKey(
    jsonName: 'SOFT_KEY',
    label: 'Soft Key',
    colorValue: 0xFFBE99FE,
    wave: Wave.keys,
    cutoffHz: 4800.0,
    gain: 1.15,
    attack: 0.004,
    decay: 2.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_piano.png',
    midiProgram: 4,
  ),
  marimba(
    jsonName: 'MARIMBA',
    label: 'Marimba',
    colorValue: 0xFFD356E6,
    wave: Wave.marimba,
    cutoffHz: 2800.0,
    gain: 1.3,
    attack: 0.003,
    decay: 0.65,
    iconAsset: 'assets/images/instruments/img_dm_inst_pad.png',
    midiProgram: 12,
  ),
  warmSynth(
    jsonName: 'WARM_SYNTH',
    label: 'Warm Synth',
    colorValue: 0xFFEB9C0A,
    wave: Wave.detunedTri,
    cutoffHz: 1600.0,
    gain: 1.25,
    attack: 0.1,
    decay: 0.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_wave.png',
    midiProgram: 89,
  ),
  bells(
    jsonName: 'BELLS',
    label: 'Bells',
    colorValue: 0xFF84C199,
    wave: Wave.bells,
    cutoffHz: 5200.0,
    gain: 0.95,
    attack: 0.004,
    decay: 2.8,
    iconAsset: 'assets/images/instruments/img_dm_inst_trumpet.png',
    midiProgram: 14,
  ),
  pluck(
    jsonName: 'PLUCK',
    label: 'Pluck',
    colorValue: 0xFF39A0F4,
    wave: Wave.pluck,
    cutoffHz: 3000.0,
    gain: 1.15,
    attack: 0.003,
    decay: 0.8,
    iconAsset: 'assets/images/instruments/img_dm_inst_metronome.png',
    midiProgram: 45,
  ),
  flute(
    jsonName: 'FLUTE',
    label: 'Flute',
    colorValue: 0xFF3F5B96,
    wave: Wave.flute,
    cutoffHz: 3000.0,
    gain: 1.25,
    attack: 0.09,
    decay: 0.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_note.png',
    midiProgram: 73,
  ),
  strings(
    jsonName: 'STRINGS',
    label: 'Strings',
    colorValue: 0xFFFE99E4,
    wave: Wave.detunedTri,
    cutoffHz: 2600.0,
    gain: 1.3,
    attack: 0.09,
    decay: 0.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_violin.png',
    midiProgram: 48,
  ),
  chime(
    jsonName: 'CHIME',
    label: 'Chime',
    colorValue: 0xFF89C233,
    wave: Wave.chime,
    cutoffHz: 5500.0,
    gain: 0.85,
    attack: 0.004,
    decay: 2.2,
    iconAsset: 'assets/images/instruments/img_dm_inst_fork.png',
    midiProgram: 9,
  ),
  bass(
    jsonName: 'BASS',
    label: 'Bass',
    colorValue: 0xFF5DE092,
    wave: Wave.bass,
    cutoffHz: 1400.0,
    gain: 1.1,
    attack: 0.012,
    decay: 1.2,
    iconAsset: 'assets/images/instruments/img_dm_inst_drum.png',
    midiProgram: 33,
  ),
  eightBit(
    jsonName: 'EIGHT_BIT',
    label: '8-Bit',
    colorValue: 0xFFF2D156,
    wave: Wave.square,
    cutoffHz: 950.0,
    gain: 0.5,
    attack: 0.03,
    decay: 0.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_keyboard.png',
    midiProgram: 80,
  ),
  electronicBass(
    jsonName: 'ELECTRONIC_BASS',
    label: 'Synth Bass',
    colorValue: 0xFF158FC8,
    wave: Wave.subBass,
    cutoffHz: 1250.0,
    gain: 1.2,
    attack: 0.006,
    decay: 1.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_wave_teal.png',
    midiProgram: 38,
  ),
  guitar(
    jsonName: 'GUITAR',
    label: 'Guitar',
    colorValue: 0xFF8386F4,
    wave: Wave.guitar,
    cutoffHz: 3300.0,
    gain: 1.25,
    attack: 0.003,
    decay: 0.95,
    iconAsset: 'assets/images/instruments/img_dm_inst_guitar.png',
    midiProgram: 25,
  ),
  saxophone(
    jsonName: 'SAXOPHONE',
    label: 'Saxophone',
    colorValue: 0xFFFF8F91,
    wave: Wave.reed,
    cutoffHz: 3100.0,
    gain: 1.15,
    attack: 0.055,
    decay: 0.0,
    iconAsset: 'assets/images/instruments/img_dm_inst_sax.png',
    midiProgram: 66,
  );

  const Instrument({
    required this.jsonName,
    required this.label,
    required this.colorValue,
    required this.wave,
    required this.cutoffHz,
    required this.gain,
    required this.attack,
    required this.decay,
    required this.iconAsset,
    required this.midiProgram,
  });

  final String jsonName;
  final String label;
  final int colorValue;
  final Wave wave;
  final double cutoffHz;
  final double gain;
  final double attack;
  final double decay;
  final String iconAsset;
  final int midiProgram;

  Color get color => Color(colorValue);

  /// Display order in the Draw screen & New Melody instrument pickers
  /// (Cat voices featured first for instant Meow playback).
  static const List<Instrument> chipOrder = [
    Instrument.meow,
    Instrument.kitty,
    Instrument.purrBass,
    Instrument.softKey,
    Instrument.eightBit,
    Instrument.guitar,
    Instrument.marimba,
    Instrument.saxophone,
    Instrument.bass,
    Instrument.strings,
    Instrument.warmSynth,
    Instrument.pluck,
    Instrument.chime,
    Instrument.flute,
    Instrument.bells,
    Instrument.electronicBass,
  ];

  static Instrument parse(String? name) {
    if (name == null) return Instrument.meow;
    for (final inst in Instrument.values) {
      if (inst.jsonName == name || inst.name == name) return inst;
    }
    return Instrument.meow;
  }
}
