import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/data/data_source/sign_up/sign_up_network_data_source.dart';
import 'package:flutter_base/data/repository_impl/sign_up_repository_impl.dart';
import 'package:flutter_base/domain/repository/sign_up_repository.dart';
import 'package:flutter_base/domain/use_case/sign_up/sign_up_use_case.dart';
import 'package:flutter_base/presentation/screen/sign_up/signup_controller.dart';

class SignUpBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(() => SignUpController(Get.find<SignUpUseCase>()));
  }

  @override
  void bindingsRepository() {
    Get.put<SignUpRepository>(
        SignUpRepositoryImpl(Get.find<SignUpNetworkDataSource>()));
  }

  @override
  void bindingsUseCase() {
    Get.lazyPut(() => SignUpUseCase(Get.find<SignUpRepository>()));
  }
}
