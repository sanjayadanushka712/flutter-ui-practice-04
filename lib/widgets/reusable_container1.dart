import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class ReusableContainer1 extends StatelessWidget {
  const ReusableContainer1({
    super.key,
    required this.title,
    this.color = AppColors.forestGreen,
    this.textStyle,
    this.height = 100,
    this.onTap,
  });

  final String title;
  final Color color;
  final TextStyle? textStyle;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        child: Center(
          child: Text(
            title,
            style:
                textStyle ??
                AppTextStyles.semiBold16.copyWith(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
