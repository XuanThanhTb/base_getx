import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/presentation/screen/splash/splash_controller.dart';

class SplashBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(SplashController.new);
  }

  @override
  void bindingsRepository() {
    // TODO: implement bindingsRepository
  }

  @override
  void bindingsUseCase() {
    // TODO: implement bindingsUseCase
  }
}
