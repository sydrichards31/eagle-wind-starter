import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/components/components.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWEmptyStateView extends StatelessWidget {
  final String title;
  final String message;
  final String? imageSource;
  final String? buttonText;
  final VoidCallback? onButtonPress;
  final IconData? leadingButtonIcon;
  const EWEmptyStateView({
    super.key,
    required this.title,
    required this.message,
    this.imageSource,
    this.buttonText,
    this.onButtonPress,
    this.leadingButtonIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imageSource != null) Image.asset(imageSource!, width: 220),
            Text(title, style: EWTextStyles.extraLargeBold),
            Padding(
              padding: const EdgeInsets.only(top: 6.0, bottom: 24.0),
              child: Text(
                message,
                style: EWTextStyles.large,
                textAlign: TextAlign.center,
              ),
            ),
            if (buttonText != null && onButtonPress != null)
              EWButton(
                text: buttonText!,
                onPressed: onButtonPress,
                leadingIcon: leadingButtonIcon,
              ),
          ],
        ),
      ),
    );
  }
}
