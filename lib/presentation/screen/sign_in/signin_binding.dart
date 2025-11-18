import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_bindings.dart';
import 'package:flutter_base/data/data_source/sign_in/sign_in_network_data_source.dart';
import 'package:flutter_base/data/repository_impl/sign_in_repository_impl.dart';
import 'package:flutter_base/domain/repository/sign_in_repository.dart';
import 'package:flutter_base/domain/use_case/sign_in/sign_in_use_case.dart';
import 'package:flutter_base/presentation/screen/sign_in/signin_controller.dart';

class SignInBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(() => SignInController(
          Get.find<SignInUseCase>(),
        ));
  }

  @override
  void bindingsRepository() {
    Get.put<SignInRepository>(
      SignInRepositoryImpl(
        Get.find<SingInNetworkDataSource>(),
      ),
    );
  }

  @override
  void bindingsUseCase() {
    Get.lazyPut(
      () => SignInUseCase(
        Get.find<SignInRepository>(),
      ),
    );
  }
}
