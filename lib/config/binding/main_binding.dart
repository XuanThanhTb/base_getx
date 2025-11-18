import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/base/presentation/connectivity/connectivity_binding.dart';
import 'package:flutter_base/config/binding/local_binding.dart';
import 'package:flutter_base/config/binding/network_binding.dart';

class MainBinding extends BaseBindings {
  @override
  Future<void> dependencies() async {
    await LocalBinding().dependencies();
    ConnectivityBinding().dependencies();
    NetworkBinding().dependencies();
    super.dependencies();
  }

  @override
  void bindingsController() {}

  @override
  void bindingsRepository() {}

  @override
  void bindingsUseCase() {}
}
