import 'package:flutter/cupertino.dart';

class LivingTheme {
  // Color Palette
  static const Color softSand = Color(0xFFF4EFE9);
  static const Color warmLinen = Color(0xFFFAF6F1);
  static const Color naturalWood = Color(0xFFB18A63);
  static const Color softClay = Color(0xFFD8BFA6);
  static const Color calmMoss = Color(0xFF8EA88C);
  static const Color deepEspresso = Color(0xFF3E3328);

  // Common Gradients
  static const LinearGradient warmAmbientGradient = LinearGradient(
    colors: [softSand, warmLinen],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient glassPanelGradient = LinearGradient(
    colors: [
      Color(0xCCFAF6F1), // warmLinen with 80% opacity
      Color(0x99FAF6F1), // warmLinen with 60% opacity
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Styles
  static const TextStyle titleStyle = TextStyle(
    fontFamily: '.SF Pro Display',
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.41,
    color: deepEspresso,
  );

  static const TextStyle subtitleStyle = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.41,
    color: deepEspresso,
  );

  static const TextStyle headlineStyle = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.35,
    color: deepEspresso,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.24,
    color: deepEspresso,
  );

  static const TextStyle captionStyle = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0x993E3328), // deepEspresso with 60% opacity
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontFamily: '.SF Pro Text',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.41,
    color: softSand,
  );

  // Box Decorations
  static final BoxDecoration glassCardDecoration = BoxDecoration(
    gradient: glassPanelGradient,
    borderRadius: BorderRadius.circular(30),
    boxShadow: const [
      BoxShadow(
        color: Color(0x1A3E3328), // deepEspresso with 10% opacity
        blurRadius: 20,
        offset: Offset(0, 10),
      ),
    ],
  );

  static final BoxDecoration primaryButtonDecoration = BoxDecoration(
    color: naturalWood,
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        color: Color(0x33B18A63), // naturalWood with 20% opacity
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
  );

  // Cupertino Theme
  static const CupertinoThemeData cupertinoTheme = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: naturalWood,
    primaryContrastingColor: softSand,
    scaffoldBackgroundColor: softSand,
    barBackgroundColor: Color(0xCCFAF6F1),
    textTheme: CupertinoTextThemeData(
      primaryColor: deepEspresso,
      textStyle: bodyStyle,
      navTitleTextStyle: headlineStyle,
      navLargeTitleTextStyle: titleStyle,
    ),
  );
}
