import 'dart:async';

import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_controller.dart';
import 'package:flutter_base/config/routes/app_routes.dart';
import 'package:flutter_base/config/routes/route_navigation.dart';
import 'package:flutter_base/utils/service/local_storage_data_source.dart';

class SplashController extends BaseController {
  final localStorageDataSource = Get.find<LocalStorageDataSource>();
  @override
  void onInit() {
    Timer(const Duration(seconds: 3), nextScreen);
    super.onInit();
  }

  void nextScreen() async {
    // final userId = await getUserId();
    // if (userId == null) {
    //   pushAndPop(AppRoutes.signIn);
    //   return;
    // }
    pushAndPop(AppRoutes.signIn);
  }

  Future<String?> getUserId() async {
    final userId = await localStorageDataSource.getUserId();
    return userId;
  }
}
