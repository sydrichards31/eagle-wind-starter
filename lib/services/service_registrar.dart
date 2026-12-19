import 'package:eagle_wind_starter/services/navigation_service.dart';
import 'package:get_it/get_it.dart';

class ServiceRegistrar {
  static Future<void> init() async {
    final getIt = GetIt.instance;
    getIt.registerLazySingleton<NavigationService>(() => NavigationService());
  }
}
