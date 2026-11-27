import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/services/app_prefs.dart';
import '../../../data/services/app_review_service.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../onboarding/onboarding_screens.dart';

class SettingTab extends StatefulWidget {
  const SettingTab({super.key, required this.prefs});

  final AppPrefs prefs;

  @override
  State<SettingTab> createState() => _SettingTabState();
}

class _SettingTabState extends State<SettingTab> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currentLang = LanguageOption.byCode(widget.prefs.languageCode);
    final currentLangLabel = currentLang.code == LanguageOption.systemCode
        ? l10n.systemDefaultLanguage
        : currentLang.name;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.sectionGeneral,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.muted,
            ),
          ),
        ),
        _card(
          children: [
            _row(
              icon: Icons.language_rounded,
              label: l10n.language,
              trailingText: currentLangLabel,
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LanguageScreen(prefs: widget.prefs),
                  ),
                );
                if (mounted) setState(() {});
              },
            ),
          ],
        ),

        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(
            l10n.sectionSupport,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.muted,
            ),
          ),
        ),
        _card(
          children: [
            _row(
              icon: Icons.star_rate_rounded,
              label: l10n.rateApp,
              onTap: () {
                AppReviewService(storage: widget.prefs.raw)
                    .openStoreReviewPage();
              },
            ),
            const Divider(
              height: 1,
              indent: 16,
              endIndent: 16,
              color: AppColors.track,
            ),
            _row(
              icon: Icons.share_rounded,
              label: l10n.shareApp,
              onTap: () {
                SharePlus.instance.share(
                  ShareParams(text: l10n.shareAppText),
                );
              },
            ),
            const Divider(
              height: 1,
              indent: 16,
              endIndent: 16,
              color: AppColors.track,
            ),
            _row(
              icon: Icons.privacy_tip_outlined,
              label: l10n.privacyPolicy,
              onTap: () {
                launchUrl(
                  Uri.parse(
                    'https://docs.google.com/document/d/1gBhOi9vlYuUpJBFl5gvLZAzYQ5KQxvnkclaZBttZNvo/edit?tab=t.0',
                  ),
                  mode: LaunchMode.externalApplication,
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 24),
        Center(
          child: Text(
            l10n.appVersion('1.0.3'),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ],
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Column(children: children),
    );
  }

  Widget _row({
    required IconData icon,
    required String label,
    String? trailingText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink,
                ),
              ),
            ),
            if (trailingText != null) ...[
              Flexible(
                child: Text(
                  trailingText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.muted,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
            const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
