import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWDoubleLineItem extends StatelessWidget {
  final IconData icon;
  final String description;
  final String subtext;
  final VoidCallback? onTap;
  final Widget? trailingSwitch;

  const EWDoubleLineItem({
    super.key,
    required this.icon,
    required this.description,
    required this.subtext,
    this.onTap,
    this.trailingSwitch,
  }) : assert(trailingSwitch == null || onTap == null);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorPalette.transparent,
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 22, right: 18),
        horizontalTitleGap: 24,
        minLeadingWidth: 24,
        leading: Icon(icon, color: ColorPalette.gunmetal.shade400, size: 28),
        title: Text(description, style: EWTextStyles.extraLarge),
        subtitle: Text(
          subtext,
          style: EWTextStyles.large.copyWith(
            color: ColorPalette.gunmetal.shade300,
          ),
        ),
        trailing: trailingSwitch ?? _trailingArrow,
        onTap: trailingSwitch == null ? onTap : null,
      ),
    );
  }

  Widget? get _trailingArrow => onTap == null
      ? null
      : Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: Icon(
            Icons.chevron_right,
            color: ColorPalette.gunmetal.shade200,
            size: 24,
          ),
        );
}
