import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:eagle_wind_starter/utils/utils.dart';

enum DialogResults { success, error }

class EWAlertDialog extends StatelessWidget {
  final String? title;
  final String message;
  final EdgeInsetsGeometry? contentPadding;
  final List<Widget>? actions;
  final IconData? icon;
  final Color? iconColor;
  final double iconSize;

  const EWAlertDialog({
    super.key,
    this.title,
    this.message = '',
    this.contentPadding,
    this.actions,
    this.icon,
    this.iconColor,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorPalette.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
      actionsPadding: const EdgeInsets.all(8.0),
      title: (icon != null || !title.isNullOrEmpty)
          ? Row(
              children: [
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Icon(
                      icon,
                      color: iconColor ?? ColorPalette.gunmetal.shade400,
                      size: iconSize,
                    ),
                  ),
                if (!title.isNullOrEmpty)
                  Flexible(child: Text(title!, style: EWTextStyles.headline3)),
              ],
            )
          : null,
      content: SingleChildScrollView(
        child: Text(message, style: EWTextStyles.regular),
      ),
      contentPadding: (icon != null || !title.isNullOrEmpty)
          ? const EdgeInsets.fromLTRB(24.0, 8.0, 24.0, 18.0)
          : contentPadding ?? const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 18.0),
      actions: actions,
    );
  }

  Future<T?> show<T>({
    required BuildContext context,
    bool barrierDismissible = true,
  }) async {
    return showDialog(
      barrierDismissible: barrierDismissible,
      context: context,
      builder: (_) => PopScope(canPop: barrierDismissible, child: this),
    );
  }
}
