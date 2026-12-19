import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';

class MobBlockingLoader extends StatelessWidget {
  final bool canPop;
  final MobBlockingLoaderStyle style;

  const MobBlockingLoader._({
    required this.canPop,
    required this.style,
    super.key,
  });

  factory MobBlockingLoader.classic({Key? key}) => MobBlockingLoader._(
    canPop: false,
    style: MobBlockingLoaderStyle.classic,
    key: key,
  );

  factory MobBlockingLoader.dialog({Key? key, bool canPop = false}) =>
      MobBlockingLoader._(
        canPop: canPop,
        style: MobBlockingLoaderStyle.dialog,
        key: key,
      );

  @override
  Widget build(BuildContext context) {
    if (style == MobBlockingLoaderStyle.classic) {
      return Material(
        color: ColorPalette.gunmetal.withValues(alpha: 0.2),
        child: const Center(
          child: CircularProgressIndicator(color: ColorPalette.primary),
        ),
      );
    } else {
      return PopScope(
        canPop: canPop,
        child: const Dialog.fullscreen(
          backgroundColor: Colors.transparent,
          child: Center(
            child: CircularProgressIndicator(color: ColorPalette.primary),
          ),
        ),
      );
    }
  }
}

enum MobBlockingLoaderStyle { classic, dialog }
