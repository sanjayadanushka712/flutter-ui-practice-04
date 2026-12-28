import 'package:material_ui/material_ui.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Inter';

  // Inter SemiBold - 32
  static const TextStyle semiBold32 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w600,
  );

  // Inter Bold - 20
  static const TextStyle bold20 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
  );

  // Inter SemiBold - 16
  static const TextStyle semiBold16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  // Inter Regular - 15 (#3B3636 at 75% opacity)
  static const TextStyle regular15 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );
}
