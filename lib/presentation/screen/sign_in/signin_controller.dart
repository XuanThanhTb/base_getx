import 'package:flutter/material.dart';
import 'package:flutter_base/base/presentation/base_controller.dart';
import 'package:flutter_base/config/routes/app_routes.dart';
import 'package:flutter_base/config/routes/route_navigation.dart';
import 'package:flutter_base/data/model/request/signIn/sign_in_request.dart';
import 'package:flutter_base/domain/entity/sign_in_entity.dart';
import 'package:flutter_base/domain/use_case/sign_in/sign_in_use_case.dart';
import 'package:flutter_base/utils/constants.dart';
import 'package:flutter_base/utils/service/convert.dart';
import 'package:flutter_base/utils/service/local_storage_data_source.dart';
import 'package:get/get.dart';

class SignInController extends BaseController {
  final SignInUseCase _signInUseCase;
  final localStorageDataSource = Get.find<LocalStorageDataSource>();

  late FocusNode curentFocusNode;
  final passwordVisibility = RxBool(false);
  final isFormValidated = RxBool(false);

  List<String> imageList = [facebookLogo, googleLogo, appleLogo];
  final textEditingEmail = TextEditingController();
  final textEditingPassword = TextEditingController();
  List<FocusNode> focus = List.generate(2, (index) => FocusNode());

  String? hintText;

  SignInController(this._signInUseCase);

  @override
  void onInit() {
    curentFocusNode = FocusNode();
    super.onInit();
  }

  @override
  void onClose() {
    curentFocusNode.dispose();
    textEditingPassword.dispose();
    textEditingEmail.dispose();
    super.onClose();
  }

  void onTapSignIn() {
    final data = SignInRequest(
            email: textEditingEmail.text, password: textEditingPassword.text)
        .toJson();
    final dataRequest = ConvertUtils.convertObjectToBase64(data);

    consumeState<SignInEntity?>(_signInUseCase.execute(dataRequest),
        onSuccess: _onSuccessLogin, onError: (e) {});
  }

  void _onSuccessLogin(SignInEntity? value) {
    if (value == null) return;

    push(AppRoutes.welcome);
  }

  void loginWithNotAccount() async {
    await localStorageDataSource.deleteUser();
    await localStorageDataSource.saveUserId('');
    // push(AppRoutes.dashboard);
  }

  void onTapOpenOrLock() {
    passwordVisibility.value = !passwordVisibility.value;
  }

  void onTapVisibility() {
    passwordVisibility.value = !passwordVisibility.value;
  }

  void goToSignUp() {
    push(AppRoutes.signUp);
  }
}
