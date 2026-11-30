import 'package:flutter/material.dart';
import 'package:squared/app/theme/theme.dart';
import 'package:squared/core/constants/app_assets.dart';

/// App mark rendered from the bundled logo asset with rounded corners.
class SquaredLogo extends StatelessWidget {
  const SquaredLogo({
    super.key,
    required this.size,
    this.borderRadius = 8,
    this.withGlow = false,
  });

  final double size;
  final double borderRadius;
  final bool withGlow;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        AppAssets.logo,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );

    if (!withGlow) return image;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.24),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: image,
    );
  }
}
