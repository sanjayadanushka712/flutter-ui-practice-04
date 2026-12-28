import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // Purples & Blues
  static const Color electricViolet = Color(0xFF9E00FF);
  static const Color royalIndigo = Color(0xFF7752FE);
  static const Color softPeriwinkle = Color(0xFF8E8FFA);
  static const Color iceBlue = Color(0xFFC2D9FF);

  // Yellows & Oranges
  static const Color brightYellow = Color(0xFFFFE500);
  static const Color vividOrange = Color(0xFFFF9900);
  static const Color vividOrange52 = Color(
    0x85FF9900,
  ); // 52% opacity (alpha 133 / 0x85)

  // Greens & Mint
  static const Color forestGreen = Color(0xFF2EB200);
  static const Color forestGreen53 = Color(
    0x872EB200,
  ); // 53% opacity (alpha 135 / 0x87)
  static const Color springMint = Color(0xFF06FFA5);

  // Reds
  static const Color signalRed = Color(0xFFFF1E0F);

  static Color? get slateGray => null;
}
