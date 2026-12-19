import 'package:eagle_wind_starter/components/ew_divider.dart';
import 'package:eagle_wind_starter/themes/text_styles.dart';
import 'package:material_ui/material_ui.dart';

class ShowcaseSection extends StatelessWidget {
  final String title;
  final Widget child;

  const ShowcaseSection({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: EWTextStyles.headline3),
          const SizedBox(height: 16),
          child,
          const SizedBox(height: 24),
          const EWDivider(),
        ],
      ),
    );
  }
}
