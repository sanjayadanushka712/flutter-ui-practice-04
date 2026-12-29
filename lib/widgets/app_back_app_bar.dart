import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/pages/home.dart';
import 'package:material_ui/material_ui.dart';

class AppBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppBackAppBar({
    super.key,
    required this.title,
    required this.titleColor,
    this.iconColor = AppColors.forestGreen,
    this.onBackPressed,
  });

  final String title;
  final Color titleColor;
  final Color iconColor;
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  void _handleBack(BuildContext context) {
    if (onBackPressed != null) {
      onBackPressed!();
      return;
    }
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 80,
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        color: iconColor,
        onPressed: () => _handleBack(context),
      ),
      title: Text(
        title,
        style: AppTextStyles.semiBold32.copyWith(color: titleColor),
      ),
    );
  }
}
