import 'package:flutter/material.dart';
import '../theme.dart';
import '../typography.dart';

class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final Color? color;
  final bool showRating;
  final bool showReviews;
  final int? reviewsCount;
  final TextStyle? ratingStyle;
  final TextStyle? reviewsStyle;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16,
    this.color,
    this.showRating = false,
    this.showReviews = false,
    this.reviewsCount,
    this.ratingStyle,
    this.reviewsStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final starColor = color ?? AppTheme.warning;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Stars
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final starValue = index + 1;
            final filled = rating >= starValue;
            final halfFilled = rating > index && rating < starValue;

            return Icon(
              filled
                  ? Icons.star
                  : halfFilled
                      ? Icons.star_half
                      : Icons.star_border,
              size: size,
              color: starColor,
            );
          }),
        ),
        if (showRating) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: ratingStyle ?? AppTypography.ratingText.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ],
        if (showReviews && reviewsCount != null) ...[
          const SizedBox(width: 4),
          Text(
            '(${reviewsCount})',
            style: reviewsStyle ?? AppTypography.textTheme.bodySmall
          ),
        ],
      ],
    );
  }
}
