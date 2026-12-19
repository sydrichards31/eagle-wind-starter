import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/components/ew_button.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWErrorView extends StatelessWidget {
  final String title;
  final String message;
  final String? imageSource;
  final VoidCallback? onRetry;
  const EWErrorView({
    super.key,
    required this.title,
    required this.message,
    this.imageSource,
    this.onRetry,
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
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                title,
                style: EWTextStyles.extraLargeBold,
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 6.0, bottom: 24.0),
              child: Text(
                message,
                style: EWTextStyles.large,
                textAlign: TextAlign.center,
              ),
            ),
            if (onRetry != null)
              EWButton(
                text: 'Retry',
                onPressed: onRetry,
                leadingIcon: Icons.sync,
              ),
          ],
        ),
      ),
    );
  }
}
