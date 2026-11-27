import 'dart:async';

import 'package:flutter/material.dart';

import '../../../data/ads/ad_manager.dart';
import '../../../data/ads/reward_unlock_service.dart';
import '../../../data/repositories/project_repository.dart';
import '../../../data/services/app_prefs.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../main/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.prefs,
    required this.repository,
    required this.adManager,
    required this.unlockService,
  });

  final AppPrefs prefs;
  final ProjectRepository repository;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(widget.adManager.initialize());
    });

    Timer(const Duration(milliseconds: 1200), _goNext);
  }

  void _goNext() {
    if (!mounted) return;
    final Widget next = widget.prefs.onboardingDone
        ? MainScreen(
            prefs: widget.prefs,
            repository: widget.repository,
            adManager: widget.adManager,
            unlockService: widget.unlockService,
          )
        : OnboardingScreen(
            prefs: widget.prefs,
            repository: widget.repository,
            adManager: widget.adManager,
            unlockService: widget.unlockService,
          );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => next),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
          child: Column(
            children: [
              const Spacer(),
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  'assets/images/ui/app_icon.png',
                  width: 110,
                  height: 110,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.appName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.appTagline,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const Spacer(),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: _controller.value,
                    minHeight: 7,
                    backgroundColor: AppColors.track,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.prefs,
    required this.repository,
    required this.adManager,
    required this.unlockService,
  });

  final AppPrefs prefs;
  final ProjectRepository repository;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await widget.prefs.setOnboardingDone(true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => MainScreen(
          prefs: widget.prefs,
          repository: widget.repository,
          adManager: widget.adManager,
          unlockService: widget.unlockService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      (
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
        icon: Icons.music_note_rounded,
        accent: const Color(0xFF01C8B3),
        features: [
          (Icons.draw_rounded, l10n.onboardingFeatureDraw),
          (Icons.hearing_rounded, l10n.onboardingFeatureHear),
          (Icons.celebration_rounded, l10n.onboardingFeatureFun),
        ],
      ),
      (
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
        icon: Icons.grid_view_rounded,
        accent: const Color(0xFF8386F4),
        features: [
          (Icons.gesture_rounded, l10n.modeLine),
          (Icons.apps_rounded, l10n.modePixel),
          (Icons.swap_horiz_rounded, l10n.onboardingFeatureSwitch),
        ],
      ),
      (
        title: l10n.onboardingTitle3,
        body: l10n.onboardingBody3,
        icon: Icons.piano_rounded,
        accent: const Color(0xFFEB9C0A),
        features: [
          (Icons.auto_awesome_rounded, l10n.onboardingFeatureTemplates),
          (Icons.palette_rounded, l10n.onboardingFeatureColors),
          (Icons.library_music_rounded, l10n.onboardingFeatureInstruments),
        ],
      ),
    ];

    final isLast = _page == pages.length - 1;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: _finish,
                child: Text(
                  l10n.skip,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, idx) {
                  final p = pages[idx];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 170,
                          height: 170,
                          decoration: BoxDecoration(
                            color: p.accent.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(p.icon, size: 84, color: p.accent),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          p.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          p.body,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: p.features
                              .map(
                                (f) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: AppColors.stroke),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(f.$1, size: 18, color: p.accent),
                                      const SizedBox(width: 6),
                                      Text(
                                        f.$2,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.ink,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (i) {
                final active = i == _page;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: active ? 24 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : AppColors.stroke,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (isLast) {
                      _finish();
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                      );
                    }
                  },
                  child: Text(
                    isLast ? l10n.getStarted : l10n.next,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key, required this.prefs});

  final AppPrefs prefs;

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.prefs.languageCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: Text(
          l10n.chooseLanguage,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await widget.prefs.setLanguageCode(_selected);
              if (context.mounted) Navigator.pop(context, _selected);
            },
            child: Text(
              l10n.apply,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: LanguageOption.all.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, idx) {
          final lang = LanguageOption.all[idx];
          final active = lang.code == _selected;
          final displayTitle = lang.code == LanguageOption.systemCode
              ? l10n.systemDefaultLanguage
              : lang.name;
          return GestureDetector(
            onTap: () => setState(() => _selected = lang.code),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: active ? AppColors.primarySoft : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: active ? AppColors.primary : AppColors.stroke,
                  width: active ? 1.8 : 1,
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 34,
                    height: 26,
                    child: Center(
                      child: lang.flagAsset != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.asset(
                                lang.flagAsset!,
                                width: 32,
                                height: 24,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Text(
                              lang.flagEmoji,
                              style: const TextStyle(fontSize: 22),
                            ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayTitle,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                        if (lang.code != LanguageOption.systemCode &&
                            lang.englishName != lang.name)
                          Text(
                            lang.englishName,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    active
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    color: active ? AppColors.primary : AppColors.muted,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
