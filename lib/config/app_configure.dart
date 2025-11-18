import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_base/config/app_flavor.dart';
import 'package:flutter_base/config/binding/main_binding.dart';

class AppConfigureFlavor {
  static Future<void> configure(Flavor flavor) async {
    WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
    );
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    await FlavorConfig.setup(flavor);
    await MainBinding().dependencies();
  }
}
