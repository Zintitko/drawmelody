class Beats {
  const Beats({
    this.bass = false,
    this.arpeggio = false,
    this.kick = false,
    this.snare = false,
    this.clap = false,
    this.hiHat = false,
    this.hiHatEighths = false,
    this.openHat = false,
    this.tom = false,
  });

  final bool bass;
  final bool arpeggio;
  final bool kick;
  final bool snare;
  final bool clap;
  final bool hiHat;
  final bool hiHatEighths;
  final bool openHat;
  final bool tom;

  bool get drum => kick && snare && hiHat;

  bool get any =>
      bass || arpeggio || kick || snare || clap || hiHat || openHat || tom;

  Beats withDrum(bool on) => copyWith(kick: on, snare: on, hiHat: on);

  Beats copyWith({
    bool? bass,
    bool? arpeggio,
    bool? kick,
    bool? snare,
    bool? clap,
    bool? hiHat,
    bool? hiHatEighths,
    bool? openHat,
    bool? tom,
  }) {
    return Beats(
      bass: bass ?? this.bass,
      arpeggio: arpeggio ?? this.arpeggio,
      kick: kick ?? this.kick,
      snare: snare ?? this.snare,
      clap: clap ?? this.clap,
      hiHat: hiHat ?? this.hiHat,
      hiHatEighths: hiHatEighths ?? this.hiHatEighths,
      openHat: openHat ?? this.openHat,
      tom: tom ?? this.tom,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Beats &&
          bass == other.bass &&
          arpeggio == other.arpeggio &&
          kick == other.kick &&
          snare == other.snare &&
          clap == other.clap &&
          hiHat == other.hiHat &&
          hiHatEighths == other.hiHatEighths &&
          openHat == other.openHat &&
          tom == other.tom;

  @override
  int get hashCode => Object.hash(
        bass,
        arpeggio,
        kick,
        snare,
        clap,
        hiHat,
        hiHatEighths,
        openHat,
        tom,
      );
}
