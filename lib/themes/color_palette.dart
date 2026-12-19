import 'package:material_ui/material_ui.dart';

class ColorPalette {
  ColorPalette();

  // --------------------------------------------------
  // BRAND COLORS
  // Customize these for each application.
  // --------------------------------------------------

  static const primary = MaterialColor(0xFF3F532B, <int, Color>{
    50: Color(0xFFF2F5EF),
    100: Color(0xFFDCE4D3),
    200: Color(0xFFBFCDAF),
    300: Color(0xFF9FB48A),
    400: Color(0xFF7C9562),
    500: Color(0xFF3F532B),
    600: Color(0xFF344524),
    700: Color(0xFF29371C),
    800: Color(0xFF202B16),
    900: Color(0xFF151D0F),
  });

  static const secondary = Color(0xFF7C895D);
  static const accent = Color(0xFFB49A64);

  // --------------------------------------------------
  // NEUTRAL COLORS
  // Shared across applications.
  // --------------------------------------------------

  static const gunmetal = MaterialColor(0xFF292F36, <int, Color>{
    50: Color(0xFFF5F6F8),
    100: Color(0xFFC1C8D0),
    200: Color(0xFF96A1AF),
    300: Color(0xFF627181),
    400: Color(0xFF48525F),
    500: Color(0xFF292F36),
    600: Color(0xFF24292F),
    700: Color(0xFF131619),
    800: Color(0xFF0D0F11),
    900: Color(0xFF070809),
  });

  static const platinum = MaterialColor(0xFFE7E9EC, <int, Color>{
    50: Color(0xFFFCFDFD),
    100: Color(0xFFF8F9FA),
    200: Color(0xFFF4F5F6),
    300: Color(0xFFF0F1F3),
    400: Color(0xFFEBEDEF),
    500: Color(0xFFE7E9EC),
    600: Color(0xFFD9DCE1),
    700: Color(0xFFCBCFD5),
    800: Color(0xFF5B615F),
  });

  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const transparent = Color(0x00000000);

  // --------------------------------------------------
  // FEEDBACK COLORS
  // Shared defaults across applications.
  // --------------------------------------------------

  static const success = Color(0xFF1F8447);
  static const successLight = Color(0xFFEEFBF3);

  static const error = Color(0xFFE10410);
  static const errorLight = Color(0xFFFBE4E2);

  static const warning = Color(0xFFF18F01);
  static const warningLight = Color(0xFFFFF4E5);

  static const info = Color(0xFF217AB5);
  static const infoLight = Color(0xFFF2F8FD);

  // --------------------------------------------------
  // SURFACE COLORS
  // Customize as needed for each application.
  // --------------------------------------------------

  static const background = Color(0xFFF7F5EF);
  static const surface = white;
  static const border = Color(0xFFE5E2D8);
  static const shadow = Color(0x14000000);
  static const snackbar = Color(0xFF323232);
}
