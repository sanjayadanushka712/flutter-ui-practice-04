import 'package:awsome_places/constants/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class StarRating extends StatelessWidget {
  const StarRating({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.starSize = 38,
    this.backgroundColor = AppColors.lightGray31,
    this.borderRadius = 40,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    this.selectedColor = AppColors.brightYellow,
    this.unselectedColor = AppColors.charcoal75,
  });

  final int rating;
  final ValueChanged<int> onRatingChanged;
  final double starSize;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Color selectedColor;
  final Color unselectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(5, (index) {
          final starNumber = index + 1;
          final isSelected = starNumber <= rating;

          return GestureDetector(
            onTap: () => onRatingChanged(starNumber),
            child: Icon(
              Icons.star_rounded,
              size: starSize,
              color: isSelected ? selectedColor : unselectedColor,
            ),
          );
        }),
      ),
    );
  }
}
