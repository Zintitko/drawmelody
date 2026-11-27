import 'dart:ui';

enum Wave {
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
  softKey(
    jsonName: 'SOFT_KEY',
    label: 'Soft Key',
    colorValue: 0xFFBE99FE, // -4285954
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
    colorValue: 0xFFD356E6, // -2926810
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
    colorValue: 0xFFEB9C0A, // -1336310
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
    colorValue: 0xFF84C199, // -8077335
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
    colorValue: 0xFF39A0F4, // -13001356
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
    colorValue: 0xFF3F5B96, // -12624186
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
    colorValue: 0xFFFE99E4, // -91676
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
    colorValue: 0xFF89C233, // -7749037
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
    colorValue: 0xFF5DE092, // -10625390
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
    colorValue: 0xFFF2D156, // -863882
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
    colorValue: 0xFF158FC8, // -15364216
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
    colorValue: 0xFF8386F4, // -8157452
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
    colorValue: 0xFFFF8F91, // -28783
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

  /// Display order in the Draw screen instrument strip (matches InstrumentChips.ORDER).
  static const List<Instrument> chipOrder = [
    Instrument.guitar,
    Instrument.bass,
    Instrument.eightBit,
    Instrument.saxophone,
    Instrument.strings,
    Instrument.softKey,
    Instrument.warmSynth,
    Instrument.marimba,
    Instrument.pluck,
    Instrument.chime,
    Instrument.flute,
    Instrument.bells,
    Instrument.electronicBass,
  ];

  static Instrument parse(String? name) {
    if (name == null) return Instrument.softKey;
    for (final inst in Instrument.values) {
      if (inst.jsonName == name || inst.name == name) return inst;
    }
    return Instrument.softKey;
  }
}
