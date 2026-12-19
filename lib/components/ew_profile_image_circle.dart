import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWProfileImageCircle extends StatelessWidget {
  final String initials;
  final double size;
  final Color backgroundColor;

  const EWProfileImageCircle({
    super.key,
    required this.initials,
    this.size = 60,
    this.backgroundColor = ColorPalette.accent,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: backgroundColor,
      child: Text(
        initials,
        style: TextStyle(
          color: ColorPalette.gunmetal,
          fontSize: size * 0.38,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
