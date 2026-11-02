import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.currentRating,
    required this.onRated,
  });

  final int currentRating;
  final ValueChanged<int> onRated;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (index) {
          final starValue = index + 1;
          final isFilled = starValue <= currentRating;

          return GestureDetector(
            onTap: () => onRated(starValue),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Icon(
                isFilled ? Icons.star_rounded : Icons.star_border_rounded,
                color: AppColors.secondary,
                size: 28.r,
              ),
            ),
          );
        }),
      ),
    );
  }
}
