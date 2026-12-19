import 'package:eagle_wind_starter/modules/tabs/bottom_tab_type.dart';
import 'package:material_ui/material_ui.dart';

class BottomTabBarItem {
  final BottomTabType tabType;
  final String title;
  final WidgetBuilder builder;
  final Widget icon;
  final Widget activeIcon;
  final String label;

  BottomTabBarItem({
    required this.tabType,
    required this.title,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.builder,
  });
}
