import 'package:badges/badges.dart' as badges;
import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';

class EWBadge extends StatelessWidget {
  final Widget icon;
  final bool showBadge;
  final bool showBorder;
  final double badgePadding;

  const EWBadge({
    super.key,
    required this.icon,
    required this.showBadge,
    this.showBorder = true,
    this.badgePadding = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return badges.Badge(
      position: badges.BadgePosition.topEnd(
        top: badgePadding,
        end: badgePadding,
      ),
      showBadge: showBadge,
      badgeStyle: badges.BadgeStyle(
        badgeColor: ColorPalette.error,
        borderRadius: showBorder ? BorderRadius.circular(4) : BorderRadius.zero,
        borderSide: showBorder
            ? const BorderSide(color: ColorPalette.white)
            : BorderSide.none,
        elevation: 0,
      ),
      child: icon,
    );
  }
}
