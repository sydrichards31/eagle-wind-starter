import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWSingleLineItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? textColor;
  final bool displayArrow;

  const EWSingleLineItem({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.iconColor,
    this.textColor,
    this.displayArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 22, right: 18),
      horizontalTitleGap: 24,
      minLeadingWidth: 24,
      leading: Icon(
        icon,
        color: iconColor ?? ColorPalette.gunmetal.shade400,
        size: 24,
      ),
      title: Text(
        label,
        style: EWTextStyles.extraLarge.copyWith(
          color: textColor ?? ColorPalette.gunmetal.shade400,
        ),
      ),
      trailing: displayArrow
          ? Icon(
              Icons.chevron_right,
              color: ColorPalette.gunmetal.shade200,
              size: 24,
            )
          : null,
      onTap: onTap,
    );
  }
}
