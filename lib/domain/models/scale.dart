enum MusicalScale {
  pentatonic('PENTATONIC', 'Pentatonic', [0, 2, 4, 7, 9]),
  major('MAJOR', 'Major', [0, 2, 4, 5, 7, 9, 11]),
  minor('MINOR', 'Minor', [0, 2, 3, 5, 7, 8, 10]),
  blues('BLUES', 'Blues', [0, 3, 5, 6, 7, 10]),
  chromatic('CHROMATIC', 'Chromatic', [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]),
  minorPentatonic('MINOR_PENTATONIC', 'Minor Pentatonic', [0, 3, 5, 7, 10]),
  harmonicMinor('HARMONIC_MINOR', 'Harmonic Minor', [0, 2, 3, 5, 7, 8, 11]),
  dorian('DORIAN', 'Dorian', [0, 2, 3, 5, 7, 9, 10]),
  phrygian('PHRYGIAN', 'Phrygian', [0, 1, 3, 5, 7, 8, 10]),
  lydian('LYDIAN', 'Lydian', [0, 2, 4, 6, 7, 9, 11]),
  mixolydian('MIXOLYDIAN', 'Mixolydian', [0, 2, 4, 5, 7, 9, 10]);

  const MusicalScale(this.jsonName, this.label, this.intervals);

  final String jsonName;
  final String label;
  final List<int> intervals;

  static const int _octaves = 3;
  static const int _semitones = 12;

  int midiForRow(int row, int rows, int rootMidi) {
    final safeRows = rows < 1 ? 1 : rows;
    final last = safeRows - 1;
    final inverted = (last - row).clamp(0, last);
    final totalNotes = intervals.length * _octaves;
    int degree = 0;
    if (totalNotes < safeRows) {
      degree = (inverted * (totalNotes + 1)) ~/ safeRows;
    } else if (safeRows != 1) {
      degree = (inverted * totalNotes) ~/ last;
    }
    return rootMidi +
        (degree ~/ intervals.length) * _semitones +
        intervals[degree % intervals.length];
  }

  static MusicalScale parse(String? name) {
    if (name == null) return MusicalScale.pentatonic;
    for (final s in MusicalScale.values) {
      if (s.jsonName == name || s.name == name) return s;
    }
    return MusicalScale.pentatonic;
  }
}

const List<String> kKeyNames = [
  'C',
  'C#',
  'D',
  'D#',
  'E',
  'F',
  'F#',
  'G',
  'G#',
  'A',
  'A#',
  'B',
];

String keyNameForMidi(int rootMidi) {
  final idx = (rootMidi - 48).clamp(0, 11);
  return kKeyNames[idx];
}
