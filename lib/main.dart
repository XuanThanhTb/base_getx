import 'package:flutter/material.dart';
import 'package:flutter_base/presentation/flutter_app.dart';
import 'package:flutter_base/config/app_configure.dart';
import 'package:flutter_base/config/app_flavor.dart';

void main() async {
  await AppConfigureFlavor.configure(Flavor.dev);
  runApp(const FlutterApp());
}
