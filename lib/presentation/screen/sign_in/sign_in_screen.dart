import 'package:flutter/material.dart';
import 'package:flutter_base/base/presentation/screen_base.dart';
import 'package:flutter_base/config/styles/app_text_style.dart';
import 'package:get/get.dart';
import 'package:flutter_base/presentation/screen/sign_in/signin_controller.dart';
import 'package:flutter_base/utils/common_widgets.dart';
import 'package:flutter_base/config/styles/app_color.dart';

class SignInScreen extends GetWidget<SignInController> {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenBase(
      showAppBar: false,
      body: SingleChildScrollView(
        child: SizedBox(
          width: Get.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 72),
              Text(
                'login'.tr,
                style: AppTextStyle.normalTextStyle(fontSize: 22),
                textAlign: TextAlign.center,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'inputInfoBelow'.tr,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.white60),
                ),
              ),
              const SizedBox(height: 16),
              Column(
                children: [
                  Wrap(
                    spacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    direction: Axis.vertical,
                    children: [
                      TextFormField(
                        controller: controller.textEditingEmail,
                        focusNode: controller.focus[0],
                        keyboardType: TextInputType.emailAddress,
                        cursorHeight: 24,
                        style: AppTextStyle.normalTextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle: AppTextStyle.normalTextStyle(
                            fontSize: 14,
                          ),
                          constraints: textFormFieldBoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width - 32),
                          prefixIcon: const Icon(Icons.email_rounded),
                        ),
                      ),
                      TextFormField(
                        controller: controller.textEditingPassword,
                        focusNode: controller.focus[1],
                        style: AppTextStyle.normalTextStyle(fontSize: 16),
                        decoration: InputDecoration(
                          labelText: 'password'.tr,
                          labelStyle: AppTextStyle.normalTextStyle(
                            fontSize: 14,
                          ),
                          constraints: textFormFieldBoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width - 32),
                          prefixIcon: Obx(() {
                            return IconButton(
                              onPressed: controller.onTapOpenOrLock,
                              icon: controller.passwordVisibility.value
                                  ? const Icon(Icons.lock_open_rounded)
                                  : const Icon(Icons.lock),
                            );
                          }),
                          suffixIcon: Obx(() {
                            return IconButton(
                                onPressed: controller.onTapVisibility,
                                icon: Icon(controller.passwordVisibility.value
                                    ? Icons.visibility
                                    : Icons.visibility_off));
                          }),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: controller.onTapSignIn,
                    child: redirectionButtonContainer(
                        title: 'login'.tr,
                        width: MediaQuery.of(context).size.width - 32),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: controller.loginWithNotAccount,
                    child: redirectionButtonContainer(
                        color: AppColor.color50565C,
                        title: 'loginWithoutPass'.tr,
                        width: MediaQuery.of(context).size.width - 32),
                  ),
                ],
              ),
              const SizedBox(height: 200),
              Row(
                children: <Widget>[
                  const Expanded(
                    child: Divider(
                      indent: 16,
                      endIndent: 8,
                      thickness: 3,
                    ),
                  ),
                  Text(
                    'other'.tr,
                    style: AppTextStyle.normalTextStyle(
                      fontSize: 14,
                    ),
                  ),
                  const Expanded(
                    child: Divider(
                      indent: 8,
                      endIndent: 16,
                      thickness: 3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'notHaveAccount'.tr,
                    style: AppTextStyle.normalTextStyle(
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    onPressed: controller.goToSignUp,
                    child: Text(
                      'register'.tr,
                      style: AppTextStyle.normalTextStyle(
                          color: Colors.red, fontSize: 14),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
