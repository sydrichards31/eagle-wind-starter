import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';

class MobDialog extends StatelessWidget {
  final EdgeInsets? insetPadding;
  final Widget child;

  const MobDialog({super.key, this.insetPadding, required this.child});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorPalette.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
      insetPadding: insetPadding,
      child: child,
    );
  }
}
