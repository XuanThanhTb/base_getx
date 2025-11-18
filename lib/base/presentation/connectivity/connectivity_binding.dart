import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/base/presentation/connectivity/connectivity_controller.dart';

class ConnectivityBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.put(ConnectivityController());
  }

  @override
  void bindingsRepository() {}

  @override
  void bindingsUseCase() {}
}
