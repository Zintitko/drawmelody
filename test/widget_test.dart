import 'dart:typed_data';

import 'package:draw_melody/data/ads/ad_config.dart';
import 'package:draw_melody/data/ads/reward_unlock_service.dart';
import 'package:draw_melody/data/audio/sequencer.dart';
import 'package:draw_melody/data/export/midi_exporter.dart';
import 'package:draw_melody/data/export/wav_exporter.dart';
import 'package:draw_melody/data/services/app_prefs.dart';
import 'package:draw_melody/data/services/app_review_service.dart';
import 'package:draw_melody/data/services/built_in_templates.dart';
import 'package:draw_melody/data/services/project_json.dart';
import 'package:draw_melody/domain/models/beats.dart';
import 'package:draw_melody/domain/models/brush.dart';
import 'package:draw_melody/domain/models/drawing_background.dart';
import 'package:draw_melody/domain/models/instrument.dart';
import 'package:draw_melody/domain/models/project.dart';
import 'package:draw_melody/domain/models/scale.dart';
import 'package:draw_melody/l10n/l10n_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('MusicalScale maps rows monotonically from high (row 0) to root (last row)', () {
    const rows = Project.defaultRows;
    final bottomMidi = MusicalScale.pentatonic.midiForRow(rows - 1, rows, 48);
    final topMidi = MusicalScale.pentatonic.midiForRow(0, rows, 48);
    expect(bottomMidi, 48);
    expect(topMidi, greaterThan(bottomMidi));
  });

  test('ProjectJson round-trips strokes, beats, scale, and background', () {
    final original = BuiltInTemplates.all.first.project.copyWith(
      id: 'roundtrip-1',
      beats: const Beats(kick: true, snare: true, hiHat: true, arpeggio: true),
      selectedBrush: BrushType.paintbrush,
      selectedBrushSize: BrushSize.large,
      background: const GradientBackground(
        startColorValue: 0xFFE3F7FF,
        endColorValue: 0xFFFFF5E4,
        radial: true,
        opacity: 0.75,
      ),
    );
    final encoded = ProjectJson.toJson(original);
    final decoded = ProjectJson.parse(encoded);

    expect(decoded.id, original.id);
    expect(decoded.bpm, original.bpm);
    expect(decoded.scale, original.scale);
    expect(decoded.beats, original.beats);
    expect(decoded.selectedBrush, BrushType.paintbrush);
    expect(decoded.selectedBrushSize, BrushSize.large);
    expect(decoded.background, original.background);
    expect(decoded.strokes.length, original.strokes.length);
  });

  test('OfflineRenderer synthesizes non-silent audio and WavExporter writes valid RIFF WAV', () {
    final project = BuiltInTemplates.all.first.project;
    final samples = OfflineRenderer.render(project, rate: 22050);
    expect(samples.length, greaterThan(22050));

    final peak = samples.fold<double>(0.0, (m, v) => v.abs() > m ? v.abs() : m);
    expect(peak, greaterThan(0.05));
    expect(peak, lessThanOrEqualTo(1.0));

    final wav = WavExporter.encode(samples, 22050);
    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(String.fromCharCodes(wav.sublist(8, 12)), 'WAVE');
    expect(wav.length, WavExporter.headerBytes + samples.length * 2);
  });

  test('MidiExporter generates valid SMF header and track', () {
    final project = BuiltInTemplates.all.first.project;
    final midi = MidiExporter.encode(project);
    expect(String.fromCharCodes(midi.sublist(0, 4)), 'MThd');
    expect(String.fromCharCodes(midi.sublist(14, 18)), 'MTrk');
    expect(midi.length, greaterThan(40));
  });

  test('All 16 instruments (including Meow, Kitty, and Purr Bass) render finite samples without NaN', () {
    expect(Instrument.values.length, 16);
    expect(Instrument.chipOrder.first, Instrument.meow);
    expect(BuiltInTemplates.all.first.id, 'tpl_meow_cat');
    for (final inst in Instrument.values) {
      final project = Project(
        strokes: [
          Stroke(
            instrument: inst,
            points: const [NormPoint(0.1, 0.5), NormPoint(0.5, 0.5)],
            cells: GridMath.cellsAlong(
              const [NormPoint(0.1, 0.5), NormPoint(0.5, 0.5)],
              Project.defaultSteps,
              Project.defaultRows,
            ),
          ),
        ],
      );
      final seq = Sequencer(sampleRate: 22050, looping: false)
        ..setProject(project)
        ..start();
      final buf = Float32List(2048);
      seq.render(buf, buf.length);
      for (final s in buf) {
        expect(s.isFinite, isTrue, reason: 'Non-finite sample for $inst');
      }
    }
  });

  test('AdConfig uses uniform Google AdMob configuration without geo-routing', () {
    expect(AdConfig.admobAppId, 'ca-app-pub-6687779687898901~2221136824');
    expect(AdConfig.interstitialCooldown, const Duration(seconds: 90));
    expect(AdConfig.admobBannerUnitId, isNotEmpty);
    expect(AdConfig.admobInterstitialUnitId, isNotEmpty);
    expect(AdConfig.admobRewardedUnitId, isNotEmpty);
  });

  test('All instruments, templates, and backgrounds are unlocked offline by default', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await AppPrefs.load();
    final defaultService = RewardUnlockService(storage: prefs.raw);
    for (final inst in Instrument.values) {
      expect(defaultService.isInstrumentLocked(inst), isFalse);
    }
    for (final tpl in BuiltInTemplates.all) {
      expect(defaultService.isTemplateLocked(tpl.id), isFalse);
    }

    // Custom lock set still requires 3 verified watches when configured
    final service = RewardUnlockService(
      storage: prefs.raw,
      customLockedInstruments: {Instrument.saxophone},
    );
    final key = RewardUnlockService.instrumentFeatureKey(Instrument.saxophone);

    expect(service.isInstrumentLocked(Instrument.saxophone), isTrue);
    expect(service.isInstrumentLocked(Instrument.softKey), isFalse);
    expect(service.watchCount(key), 0);

    expect(await service.recordVerifiedReward(key), isFalse);
    expect(service.watchCount(key), 1);
    expect(service.isInstrumentLocked(Instrument.saxophone), isTrue);

    expect(await service.recordVerifiedReward(key), isFalse);
    expect(service.watchCount(key), 2);
    expect(service.isInstrumentLocked(Instrument.saxophone), isTrue);

    expect(await service.recordVerifiedReward(key), isTrue);
    expect(service.watchCount(key), 3);
    expect(service.isInstrumentLocked(Instrument.saxophone), isFalse);
  });

  test('Localization loads all 27 global locales and migrates legacy codes', () async {
    expect(AppLocalizations.supportedLocales.length, 27);
    expect(LanguageOption.normalizeLegacyCode('in'), 'id');
    expect(LanguageOption.normalizeLegacyCode('phi'), 'fil');

    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = await AppLocalizations.delegate.load(locale);
      expect(l10n.appName, isNotEmpty);
      expect(l10n.appTagline, isNotEmpty);
      expect(l10n.instMeow, isNotEmpty);
      expect(l10n.instKitty, isNotEmpty);
      expect(l10n.instPurrBass, isNotEmpty);
      expect(l10n.tplMeowCat, isNotEmpty);
      expect(l10n.tplPixelKitty, isNotEmpty);
      expect(l10n.unlockFeatureTitle('Meow'), isNotEmpty);
    }

    final en = await AppLocalizations.delegate.load(const Locale('en'));
    expect(en.appName, 'Draw Cat Music: Meow Sounds');

    final ar = await AppLocalizations.delegate.load(const Locale('ar'));
    expect(ar.appName, contains('قطة'));

    final esLatAm = await AppLocalizations.delegate.load(const Locale('es', '419'));
    expect(esLatAm.tabSettings, 'Configuración');

    final id = await AppLocalizations.delegate.load(const Locale('id'));
    expect(id.appTagline, contains('kucing'));
  });

  test('AppReviewService enforces App Store ID, positive milestone, and 3/year policy cap', () async {
    expect(AppReviewService.iosAppStoreId, '6840095712');
    expect(
      AppReviewService.iosWriteReviewUri.toString(),
      'https://apps.apple.com/app/id6840095712?action=write-review',
    );

    SharedPreferences.setMockInitialValues({});
    final prefs = await AppPrefs.load();
    var now = DateTime(2026, 1, 1);
    var promptCalls = 0;

    final review = AppReviewService(
      storage: prefs.raw,
      clock: () => now,
      nativePromptInvoker: () async {
        promptCalls++;
        return true;
      },
    );

    // 1st action does not prompt yet
    expect(await review.recordPositiveActionAndMaybePrompt(), isFalse);
    expect(promptCalls, 0);

    // 2nd action prompts (#1)
    expect(await review.recordPositiveActionAndMaybePrompt(), isTrue);
    expect(promptCalls, 1);

    // Within 30-day cooldown -> blocked
    now = now.add(const Duration(days: 15));
    expect(await review.recordPositiveActionAndMaybePrompt(), isFalse);
    expect(promptCalls, 1);

    // After 31 days -> prompts (#2)
    now = now.add(const Duration(days: 16));
    expect(await review.recordPositiveActionAndMaybePrompt(), isTrue);
    expect(promptCalls, 2);

    // After another 31 days -> prompts (#3)
    now = now.add(const Duration(days: 31));
    expect(await review.recordPositiveActionAndMaybePrompt(), isTrue);
    expect(promptCalls, 3);

    // 4th prompt within 365 days -> blocked by Apple 3/year cap
    now = now.add(const Duration(days: 40));
    expect(await review.recordPositiveActionAndMaybePrompt(), isFalse);
    expect(promptCalls, 3);
  });
}
