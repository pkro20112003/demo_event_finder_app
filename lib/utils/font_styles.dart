part of 'utils.dart';

class FontStyles {
  FontStyles._(); // no instances

  static const String _fontFamily = 'NeueMontreal';

  // 🔹 Base method (used internally)
  static TextStyle _base(
    double size,
    FontWeight weight, {
    Color? color,
    double? height,
    double? letterSpacing,
    bool underline = false,
    Color? underlineColor,
    double? underlineThickness,
    bool lineThrough = false,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      decoration: underline
          ? TextDecoration.underline
          : lineThrough
          ? TextDecoration.lineThrough
          : TextDecoration.none,
      decorationColor: underlineColor ?? color,
      decorationThickness: underlineThickness,
    );
  }

  // =========================
  // 🔠 HEADINGS
  // =========================

  static TextStyle h2({Color? color}) =>
      _base(28, FontWeight.w700, color: color ?? AppColors.black);

  static TextStyle h3({Color? color}) =>
      _base(24, FontWeight.w600, color: color ?? AppColors.black);

  static TextStyle h4({Color? color}) =>
      _base(22, FontWeight.w700, color: color ?? AppColors.black);

  static TextStyle h5({Color? color}) =>
      _base(22, FontWeight.w500, color: color ?? AppColors.black);

  // =========================
  // 📝 BODY TEXT
  // =========================
  static TextStyle bodyLarge({Color? color}) =>
      _base(18, FontWeight.w500, color: color ?? AppColors.black);

  static TextStyle bodyMedium({Color? color}) =>
      _base(16, FontWeight.w500, color: color ?? AppColors.black);

  static TextStyle bodySmall({Color? color}) =>
      _base(12, FontWeight.w400, color: color ?? AppColors.black);

  // =========================
  //  LABELS / BUTTONS //place holder
  // =========================
  static TextStyle colorButton({Color? color}) =>
      _base(16, FontWeight.w600, color: color ?? AppColors.white);

  static TextStyle outlinedButton({Color? color}) =>
      _base(18, FontWeight.w400, color: color ?? AppColors.black);
}
