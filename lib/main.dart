import 'package:eagle_wind_starter/modules/root.dart';
import 'package:eagle_wind_starter/services/service_registrar.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceRegistrar.init();
  runApp(const Root());
}
