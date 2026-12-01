import 'package:flutter/material.dart';

import 'data/ads/ad_manager.dart';
import 'data/ads/reward_unlock_service.dart';
import 'data/repositories/project_repository.dart';
import 'data/services/app_prefs.dart';
import 'l10n/l10n_extensions.dart';
import 'ui/core/app_theme.dart';
import 'ui/features/onboarding/onboarding_screens.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await AppPrefs.load();
  final repository = ProjectRepository();
  final adManager = AdManager(prefs: prefs);
  final unlockService = RewardUnlockService(storage: prefs.raw);
  runApp(
    DrawMelodyApp(
      prefs: prefs,
      repository: repository,
      adManager: adManager,
      unlockService: unlockService,
    ),
  );
}

class DrawMelodyApp extends StatelessWidget {
  const DrawMelodyApp({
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
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) {
        return MaterialApp(
          onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: prefs.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SplashScreen(
            prefs: prefs,
            repository: repository,
            adManager: adManager,
            unlockService: unlockService,
          ),
        );
      },
    );
  }
}
