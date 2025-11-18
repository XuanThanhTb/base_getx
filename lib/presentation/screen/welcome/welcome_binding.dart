import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/presentation/screen/welcome/welcome_controller.dart';

class WelcomeBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(WelcomeController.new);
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
