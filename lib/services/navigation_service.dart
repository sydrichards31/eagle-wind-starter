import 'package:eagle_wind_starter/themes/color_palette.dart';
import 'package:material_ui/material_ui.dart';

class NavigationService {
  final navigatorKey = GlobalKey<NavigatorState>();

  Future<T?> push<T>({required Widget widget}) async {
    if (navigatorKey.currentState != null) {
      return navigatorKey.currentState!.push<T>(
        MaterialPageRoute(builder: (context) => widget),
      );
    }
    return null;
  }

  Future<T?> showDraggableBottomSheet<T>({required Widget widget}) async {
    final context = navigatorKey.currentContext;
    if (context == null) return null;

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: false,
      backgroundColor: ColorPalette.transparent,
      sheetAnimationStyle: const AnimationStyle(
        duration: Duration(milliseconds: 350),
        reverseDuration: Duration(milliseconds: 250),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.95,
          child: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute(builder: (_) => widget),
          ),
        );
      },
    );
  }

  void pop<T>({T? result}) {
    if (navigatorKey.currentState != null) {
      return navigatorKey.currentState!.pop<T>(result);
    }
  }
}
