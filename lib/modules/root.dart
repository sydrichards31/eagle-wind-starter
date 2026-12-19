import 'package:eagle_wind_starter/modules/showcase/component_showcase.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:eagle_wind_starter/services/navigation_service.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => RootState();
}

class RootState extends State<Root> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {}

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => AppThemes.theme,
      child: Builder(
        builder: (context) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            navigatorKey: GetIt.I<NavigationService>().navigatorKey,
            title: context.read<AppTheme>().appName,
            theme: ThemeData(
              primaryColor: ColorPalette.primary,
              scaffoldBackgroundColor: ColorPalette.background,
              colorScheme: const ColorScheme.light(
                primary: ColorPalette.primary,
                onPrimary: ColorPalette.white,
                secondary: ColorPalette.secondary,
                surface: ColorPalette.surface,
                onSurface: ColorPalette.gunmetal,
                error: ColorPalette.error,
              ),
              appBarTheme: AppBarTheme(
                backgroundColor: ColorPalette.primary,
                foregroundColor: ColorPalette.white,
                titleTextStyle: EWTextStyles.largeBold.copyWith(
                  color: ColorPalette.white,
                ),
              ),
              useMaterial3: false,
            ),
            home: const ComponentShowcase(),
          );
        },
      ),
    );
  }
}
