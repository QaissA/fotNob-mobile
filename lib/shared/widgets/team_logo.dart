import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';

class TeamLogo extends StatelessWidget {
  const TeamLogo({
    required this.logoUrl,
    this.size = AppSpacing.teamLogoSize,
    this.onTap,
    super.key,
  });

  final String? logoUrl;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final image = logoUrl == null || logoUrl!.isEmpty
        ? _placeholder(size)
        : CachedNetworkImage(
            imageUrl: logoUrl!,
            width: size,
            height: size,
            fit: BoxFit.contain,
            placeholder: (_, __) => _placeholder(size),
            errorWidget: (_, __, ___) => _placeholder(size),
          );

    if (onTap == null) return image;
    return GestureDetector(onTap: onTap, child: image);
  }

  static Widget _placeholder(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.surfaceBright,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Icon(
        Icons.sports_soccer,
        color: AppColors.onSurfaceVariant,
        size: 16,
      ),
    );
  }
}
