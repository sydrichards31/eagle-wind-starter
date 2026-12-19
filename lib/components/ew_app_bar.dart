import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? titleWidget;
  final bool? centerTitle;
  final Widget? leading;
  final List<Widget>? trailingActions;
  final Color? backgroundColor;
  final Color? textColor;
  final bool elevation;

  const EWAppBar({
    super.key,
    required this.title,
    this.titleWidget,
    this.centerTitle,
    this.leading,
    this.trailingActions,
    this.backgroundColor,
    this.textColor,
    this.elevation = true,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppBar(
          title:
              titleWidget ??
              Text(
                title,
                style: EWTextStyles.appHeader.copyWith(
                  color: textColor ?? ColorPalette.white,
                ),
              ),
          centerTitle: centerTitle,
          elevation: elevation ? null : 0,
          iconTheme: IconThemeData(color: textColor ?? ColorPalette.white),
          backgroundColor: backgroundColor ?? ColorPalette.primary,
          leading: leading,
          actions: trailingActions,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
