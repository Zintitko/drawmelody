import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

/// App Store & Play Store policy-compliant review service.
///
/// Strictly follows Apple App Store Review Guidelines 1.1.7 & 5.6.1:
/// - Uses Apple's official native `SKStoreReviewController.requestReview(in:)`
///   API for automatic prompts (never review-gating or custom star interceptors).
/// - Triggers only after genuine positive moments (e.g. saving or exporting a
///   melody), never on cold launch or during onboarding.
/// - Respects Apple's frequency limits (min 30 days between prompts, max 3 per
///   365-day rolling window).
/// - Provides a direct `?action=write-review` App Store link for the manual
///   "Rate App" button in Settings.
class AppReviewService {
  AppReviewService({
    required SharedPreferences storage,
    DateTime Function()? clock,
    Future<bool> Function()? nativePromptInvoker,
  })  : _storage = storage,
        _clock = clock ?? DateTime.now,
        _nativePromptInvoker = nativePromptInvoker ?? _invokeNativePrompt;

  static const String iosAppStoreId = '6840095712';

  static final Uri iosWriteReviewUri = Uri.parse(
    'https://apps.apple.com/app/id$iosAppStoreId?action=write-review',
  );

  static final Uri androidStoreUri = Uri.parse(
    'https://play.google.com/store/apps/details?id=com.ezpro.drawmusic.draw_melody',
  );

  static const _channel = MethodChannel('com.ezpro.drawmusic/review');
  static const _kPositiveActions = 'review_positive_actions';
  static const _kPromptTimestamps = 'review_prompt_timestamps_ms';

  static const int minPositiveActions = 2;
  static const Duration minIntervalBetweenPrompts = Duration(days: 30);
  static const Duration rollingWindow = Duration(days: 365);
  static const int maxPromptsPerYear = 3;

  final SharedPreferences _storage;
  final DateTime Function() _clock;
  final Future<bool> Function() _nativePromptInvoker;

  int get positiveActions => _storage.getInt(_kPositiveActions) ?? 0;

  List<DateTime> _recentPromptHistory(DateTime now) {
    final raw = _storage.getStringList(_kPromptTimestamps) ?? const [];
    final cutoff = now.subtract(rollingWindow);
    return raw
        .map((s) => int.tryParse(s))
        .whereType<int>()
        .map((ms) => DateTime.fromMillisecondsSinceEpoch(ms))
        .where((dt) => dt.isAfter(cutoff))
        .toList()
      ..sort();
  }

  /// Records a positive user milestone (e.g. exporting WAV/MIDI or saving a
  /// melody) and requests the native OS review sheet if eligible.
  /// Returns `true` if the native review request was triggered.
  Future<bool> recordPositiveActionAndMaybePrompt() async {
    final nextCount = positiveActions + 1;
    await _storage.setInt(_kPositiveActions, nextCount);
    if (nextCount < minPositiveActions) return false;

    final now = _clock();
    final history = _recentPromptHistory(now);
    if (history.length >= maxPromptsPerYear) return false;
    if (history.isNotEmpty &&
        now.difference(history.last) < minIntervalBetweenPrompts) {
      return false;
    }

    final requested = await _nativePromptInvoker();
    if (requested) {
      history.add(now);
      await _storage.setStringList(
        _kPromptTimestamps,
        history.map((d) => d.millisecondsSinceEpoch.toString()).toList(),
      );
    }
    return requested;
  }

  /// Opens the official store review page directly (for the manual "Rate App"
  /// button in Settings, per Apple HIG).
  Future<bool> openStoreReviewPage() async {
    final uri = (!kIsWeb && Platform.isAndroid)
        ? androidStoreUri
        : iosWriteReviewUri;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<bool> _invokeNativePrompt() async {
    if (kIsWeb || !Platform.isIOS) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('requestInAppReview');
      return ok ?? false;
    } catch (e) {
      debugPrint('[AppReviewService] native review error: $e');
      return false;
    }
  }
}
