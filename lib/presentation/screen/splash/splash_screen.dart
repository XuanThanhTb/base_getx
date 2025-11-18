import 'package:flutter/material.dart';
import 'package:flutter_base/config/asset_paths/jpg_image_paths.dart';
import 'package:flutter_base/presentation/screen/splash/splash_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends GetWidget<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // showAppBar: false,
      backgroundColor: Colors.amber,
      body: Image.asset(
        JpgImagePaths.icSplash,
        fit: BoxFit.fill,
        width: Get.width,
        height: Get.height,
      ),
    );
  }
}
