import 'package:eagle_wind_starter/themes/color_palette.dart';
import 'package:eagle_wind_starter/themes/fonts.dart';
import 'package:eagle_wind_starter/themes/images.dart';
import 'package:eagle_wind_starter/themes/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  final String appName;
  final Images images;
  final Fonts fonts;
  final ColorPalette colorPalette;
  final EWTextStyles textStyles;
  final ThemeData? lightThemeData;
  final ThemeData? darkThemeData;

  const AppTheme({
    required this.appName,
    required this.images,
    required this.fonts,
    required this.colorPalette,
    required this.textStyles,
    this.lightThemeData,
    this.darkThemeData,
  });
}

class AppThemes {
  static final theme = AppTheme(
    appName: 'My Productivity Rewards',
    images: Images(),
    fonts: Fonts(),
    colorPalette: ColorPalette(),
    textStyles: EWTextStyles(),
  );
}
