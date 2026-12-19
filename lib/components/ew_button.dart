import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final IconData? leadingIcon;

  const EWButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = ColorPalette.primary,
    this.textColor = ColorPalette.white,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        disabledBackgroundColor: ColorPalette.gunmetal.shade100,
        disabledForegroundColor: ColorPalette.gunmetal.shade400,
        minimumSize: const Size.fromHeight(52),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        elevation: 0,
        shape: const StadiumBorder(),
        textStyle: EWTextStyles.largeSemiBold,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon),
            const SizedBox(width: 8),
          ],
          Text(text),
        ],
      ),
    );
  }
}
