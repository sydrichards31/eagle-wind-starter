import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWDivider extends StatelessWidget {
  const EWDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: ColorPalette.platinum.shade500,
      thickness: 1,
      height: 1,
    );
  }
}
