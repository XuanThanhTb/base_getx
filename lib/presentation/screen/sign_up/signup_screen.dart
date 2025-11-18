import 'package:flutter/material.dart';
import 'package:flutter_base/base/presentation/screen_base.dart';
import 'package:flutter_base/config/styles/app_edge_insets.dart';
import 'package:flutter_base/config/styles/app_text_style.dart';
import 'package:get/get.dart';
import 'package:flutter_base/presentation/screen/sign_up/signup_controller.dart';
import 'package:flutter_base/utils/common_widgets.dart';

class SignUpScreen extends GetWidget<SignUpController> {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenBase(
      body: SingleChildScrollView(
        padding: AppEdgeInsets.all16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'register'.tr,
                  style: AppTextStyle.normalTextStyle(fontSize: 24),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'inputInfoBelow'.tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.normalTextStyle(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Form(
              key: controller.formKey,
              child: Wrap(
                direction: Axis.vertical,
                spacing: 16,
                children: [
                  Obx(() {
                    return Wrap(
                        spacing: 16,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        direction: Axis.vertical,
                        children: List.generate(
                          controller.textEditingCont.length,
                          (index) => TextFormField(
                              controller: controller.textEditingCont[index],
                              keyboardType: getStartWithEmail(
                                      isEmail: controller.isEmail)[index]
                                  .keyboardType,
                              obscureText: index == 2
                                  ? !controller.passwordVisibility.value
                                  : false,
                              focusNode: controller.focus[index],
                              cursorHeight: 24,
                              cursorRadius: const Radius.circular(4),
                              style: AppTextStyle.normalTextStyle(fontSize: 16),
                              textCapitalization: TextCapitalization.words,
                              textInputAction:
                                  index != controller.textEditingCont.length - 1
                                      ? TextInputAction.next
                                      : TextInputAction.done,
                              decoration: InputDecoration(
                                constraints: textFormFieldBoxConstraints(
                                    maxWidth:
                                        MediaQuery.of(context).size.width - 32),
                                hintText: getStartWithEmail(
                                        isEmail: controller.isEmail)[index]
                                    .hintText,
                                prefixIcon: index != 2
                                    ? index == 1 && (controller.isEmail)
                                        ? const Icon(Icons.email)
                                        : controller.prefixIcons[index]
                                    : Obx(() {
                                        return IconButton(
                                          onPressed: controller
                                              .onTapVisibilityPassword,
                                          icon: controller
                                                  .passwordVisibility.value
                                              ? const Icon(
                                                  Icons.lock_open_rounded)
                                              : const Icon(Icons.lock),
                                        );
                                      }),
                                suffixIcon: index != 2
                                    ? null
                                    : Obx(() {
                                        return IconButton(
                                            onPressed: controller
                                                .onTapVisibilityPassword,
                                            icon: Icon(controller
                                                    .passwordVisibility.value
                                                ? Icons.visibility
                                                : Icons.visibility_off));
                                      }),
                              ),
                              onFieldSubmitted: (value) {
                                FocusScope.of(context)
                                    .requestFocus(controller.focus[index + 1]);
                              }),
                        ));
                  }),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Column(
              children: [
                GestureDetector(
                  onTap: controller.onTapSignUp,
                  child: redirectionButtonContainer(
                      width: MediaQuery.of(context).size.width - 32,
                      title: 'register'.tr),
                ),
                const SizedBox(height: 14),
              ],
            ),
            const SizedBox(height: 60),
            Row(
              children: <Widget>[
                const Expanded(
                  child: Divider(
                    endIndent: 8,
                    thickness: 3,
                  ),
                ),
                Text(
                  'other'.tr,
                  style: AppTextStyle.normalTextStyle(fontSize: 14),
                ),
                const Expanded(
                  child: Divider(
                    indent: 8,
                    thickness: 3,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'haveAccount'.tr,
                  style: AppTextStyle.normalTextStyle(
                    fontSize: 14,
                  ),
                ),
                TextButton(
                  onPressed: controller.goToSignIn,
                  child: Text(
                    'login'.tr,
                    style: AppTextStyle.normalTextStyle(
                        color: Colors.red, fontSize: 14),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
