import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const EWSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeThumbColor: ColorPalette.white,
      activeTrackColor: ColorPalette.primary,
      inactiveThumbColor: ColorPalette.white,
      inactiveTrackColor: ColorPalette.border,
    );
  }
}
