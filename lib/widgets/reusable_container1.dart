import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class ReusableContainer1 extends StatelessWidget {
  const ReusableContainer1({
    super.key,
    required this.title,
    this.color = AppColors.forestGreen,
    this.textStyle,
  });

  final String title;
  final Color color;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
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
    );
  }
}
