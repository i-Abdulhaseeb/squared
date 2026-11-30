import 'package:flutter/material.dart';
import 'package:squared/app/theme/theme.dart';
import 'package:squared/core/widgets/squared_logo.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static void _noop() {}

  static const _features = [
    (
      icon: Icons.download_outlined,
      iconColor: AppColors.primary,
      iconBg: AppColors.softLavender,
      title: 'One-tap Splitwise import',
      description: 'Bring your CSV export and rebuild every member, expense, and balance to the cent.',
    ),
    (
      icon: Icons.link,
      iconColor: AppColors.owed,
      iconBg: Color(0xFFEAF7F0),
      title: 'No sign-up for friends',
      description: 'Share a group link so anyone can view balances and add expenses in their browser.',
    ),
    (
      icon: Icons.cloud_done_rounded,
      iconColor: AppColors.ink,
      iconBg: Color(0xFFF1F3F6),
      title: 'Works offline on trips',
      description: 'Log expenses anywhere in any currency and sync automatically when back online.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final palette = context.palette;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _OnboardingHeader(onSkip: _noop),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.md,
                  AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroCard(
                      surface: theme.colorScheme.surface,
                      borderColor: palette.divider,
                      captionStyle: textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const _FreeForeverBadge(),
                    const SizedBox(height: AppSpacing.sm + 4),
                    Text(
                      'Split anything, with\nanyone, without limits.',
                      style: textTheme.displayMedium?.copyWith(height: 1.18),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Track shared trips, rent, and everyday bills with zero daily caps, no ads, and instant offline sync.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: palette.mutedText,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    for (var i = 0; i < _features.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.sm + 2),
                      _FeatureCard(
                        icon: _features[i].icon,
                        iconColor: _features[i].iconColor,
                        iconBg: _features[i].iconBg,
                        title: _features[i].title,
                        description: _features[i].description,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const _BottomActions(
              onStartGroup: _noop,
              onImportCsv: _noop,
              onJoinFromLink: _noop,
              onExistingAccount: _noop,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.xs,
      ),
      child: Row(
        children: [
          const SquaredLogo(size: 28, borderRadius: 7),
          const SizedBox(width: AppSpacing.sm),
          Text.rich(
            TextSpan(
              text: 'squared',
              style: textTheme.titleLarge,
              children: [
                WidgetSpan(
                  alignment: PlaceholderAlignment.top,
                  child: Transform.translate(
                    offset: const Offset(1, -2),
                    child: Text(
                      '2',
                      style: textTheme.labelSmall?.copyWith(
                        color: textTheme.titleLarge?.color,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: onSkip,
            child: Text('Skip', style: textTheme.titleMedium),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.surface,
    required this.borderColor,
    required this.captionStyle,
  });

  final Color surface;
  final Color borderColor;
  final TextStyle? captionStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
        horizontal: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: AppRadius.cardRadius,
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          const SquaredLogo(size: 56, borderRadius: 14, withGlow: true),
          const SizedBox(height: AppSpacing.sm + 4),
          Text('Two shares sliding into balance', style: captionStyle),
        ],
      ),
    );
  }
}

class _FreeForeverBadge extends StatelessWidget {
  const _FreeForeverBadge();

  static const _badgeFill = Color(0xFFF3F9E8);
  static const _badgeBorder = Color(0xFFC6E28B);
  static const _badgeText = Color(0xFF3E6B1E);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _badgeFill,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _badgeBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 14, color: _badgeText),
          const SizedBox(width: 6),
          Text(
            'Free & unlimited forever',
            style: textTheme.labelMedium?.copyWith(color: _badgeText),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadius.cardRadius,
        border: Border.all(color: palette.divider),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  description,
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActions extends StatelessWidget {
  const _BottomActions({
    required this.onStartGroup,
    required this.onImportCsv,
    required this.onJoinFromLink,
    required this.onExistingAccount,
  });

  final VoidCallback onStartGroup;
  final VoidCallback onImportCsv;
  final VoidCallback onJoinFromLink;
  final VoidCallback onExistingAccount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = context.palette;

    final secondaryOutlineStyle = OutlinedButton.styleFrom(
      backgroundColor: theme.colorScheme.surface,
      foregroundColor: theme.colorScheme.onSurface,
      side: BorderSide(color: palette.divider),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onStartGroup,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Start with a new group'),
                  SizedBox(width: AppSpacing.sm),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onImportCsv,
                  style: secondaryOutlineStyle,
                  icon: const Icon(
                    Icons.download_outlined,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  label: const Text('Import CSV'),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onJoinFromLink,
                  style: secondaryOutlineStyle,
                  icon: const Icon(
                    Icons.link,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  label: const Text('Join from link'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextButton(
            onPressed: onExistingAccount,
            child: const Text('I already have an account'),
          ),
        ],
      ),
    );
  }
}
