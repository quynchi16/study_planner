import 'package:flutter/material.dart';
import 'package:study_planner/l10n/app_localizations.dart';
import 'package:study_planner/ui/theme/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[AppColors.primarySoft, AppColors.surface],
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.auto_stories_outlined,
                      color: AppColors.primaryStrong,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.commonAppTitle,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.aboutGroupValue,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _AboutInfoCard(
              icon: Icons.description_outlined,
              iconBackground: AppColors.primarySoft,
              label: l10n.aboutDescriptionLabel,
              value: l10n.aboutDescriptionValue,
              isMultiline: true,
            ),
            const SizedBox(height: 10),
            _AboutInfoCard(
              icon: Icons.groups_rounded,
              iconBackground: AppColors.accentSky.withValues(alpha: 0.5),
              label: l10n.aboutGroupLabel,
              value: l10n.aboutGroupValue,
            ),
            const SizedBox(height: 10),
            _AboutInfoCard(
              icon: Icons.badge_outlined,
              iconBackground: AppColors.accentMint.withValues(alpha: 0.5),
              label: l10n.aboutMembersLabel,
              value: l10n.aboutMembersValue,
              isMultiline: true,
            ),
            const SizedBox(height: 10),
            _AboutInfoCard(
              icon: Icons.verified_outlined,
              iconBackground: AppColors.primarySoft,
              label: l10n.aboutVersionLabel,
              value: l10n.aboutVersionValue,
            ),
            const SizedBox(height: 10),
            _AboutInfoCard(
              icon: Icons.link_rounded,
              iconBackground: AppColors.accentPeach.withValues(alpha: 0.45),
              label: l10n.aboutGithubLabel,
              value: l10n.aboutGithubValue,
              isMultiline: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutInfoCard extends StatelessWidget {
  const _AboutInfoCard({
    required this.icon,
    required this.iconBackground,
    required this.label,
    required this.value,
    this.isMultiline = false,
  });

  final IconData icon;
  final Color iconBackground;
  final String label;
  final String value;
  final bool isMultiline;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primaryStrong, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: isMultiline ? 1.45 : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
