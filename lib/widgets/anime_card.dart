import 'package:flutter/material.dart';
import '../models/anime.dart';
import '../theme/app_theme.dart';

class AnimeCard extends StatelessWidget {
  final Anime anime;
  final double? width;
  final double? height;
  final bool showRating;
  final VoidCallback? onTap;

  const AnimeCard({
    super.key,
    required this.anime,
    this.width = 120,
    this.height = 180,
    this.showRating = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.cardDark,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Stack(
                    children: [
                      // Network image
                      Image.network(
                        anime.imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.cardDark,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.movie,
                                color: AppColors.textSecondary.withValues(alpha: 0.3),
                                size: 40,
                              ),
                            ),
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.cardDark,
                            ),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.accent,
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                      ),
                      // Gradient overlay
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black26,
                            ],
                          ),
                        ),
                      ),
                      if (showRating) ...[
                        Positioned(
                          top: 8,
                          left: 8,
                          child: _buildRatingBadge(),
                        ),
                        if (anime.isHD)
                          const Positioned(
                            top: 8,
                            right: 8,
                            child: _HDBadge(),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              anime.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingBadge() {
    Color bgColor;
    switch (anime.rating) {
      case 'HD':
        bgColor = AppColors.hdBg;
        break;
      case 'PG':
        bgColor = AppColors.pgBg;
        break;
      case 'PG-13':
        bgColor = AppColors.pgBg;
        break;
      case 'G':
        bgColor = AppColors.gBg;
        break;
      case 'R':
        bgColor = AppColors.rBg;
        break;
      default:
        bgColor = AppColors.ratingBg;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        anime.rating,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _HDBadge extends StatelessWidget {
  const _HDBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.hdBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        'HD',
        style: TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}