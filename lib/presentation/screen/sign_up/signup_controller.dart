import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_base/base/presentation/base_controller.dart';
import 'package:flutter_base/data/model/request/signUp/sign_up_request.dart';
import 'package:flutter_base/domain/use_case/sign_up/sign_up_use_case.dart';
import 'package:flutter_base/config/routes/app_routes.dart';
import 'package:flutter_base/config/routes/route_navigation.dart';
import 'package:flutter_base/utils/constants.dart';
import 'package:flutter_base/utils/service/convert.dart';

class SignUpController extends BaseController {
  final SignUpUseCase _signUpUseCase;
  String title = 'Email';
  bool isEmail = true;
  late GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late FocusNode curentFocusNode;
  final passwordVisibility = RxBool(false);
  bool isFormValidated = false;
  List prefixIcons = [
    const Icon(
      Icons.person_rounded,
    ),
    const Icon(Icons.call),
  ];

  List<TextEditingController> textEditingCont =
      List.generate(3, (index) => TextEditingController());

  List<FocusNode> focus = List.generate(3, (index) => FocusNode());

  List<String> imageList = [facebookLogo, googleLogo, appleLogo];
  List<String> passwordValidationTabs = [
    'Uppercase',
    'Numbers',
    'Lowercase',
    '8+ Characters'
  ];

  SignUpController(this._signUpUseCase);

  @override
  void onInit() {
    curentFocusNode = FocusNode();
    super.onInit();
  }

  @override
  void onClose() {
    curentFocusNode.dispose();
    super.onClose();
  }

  void onTapSignUp() {
    final name = textEditingCont[0].text;
    final email = textEditingCont[1].text;
    final password = textEditingCont[2].text;

    final data =
        SignUpRequest(name: name, email: email, password: password).toJson();
    final dataRequest = ConvertUtils.convertObjectToBase64(data);
    consumeState<String>(_signUpUseCase.execute(dataRequest),
        onSuccess: (value) {
      pushAndPop(AppRoutes.welcome);
    });
  }

  void goToSignIn() {
    push(AppRoutes.signIn);
  }

  void onTapVisibilityPassword() {
    passwordVisibility.value = !passwordVisibility.value;
  }
}
