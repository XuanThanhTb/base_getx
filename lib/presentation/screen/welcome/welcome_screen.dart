import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_text_style.dart';
import 'package:get/get.dart';
import 'package:flutter_base/presentation/screen/welcome/welcome_controller.dart';
import 'package:flutter_base/utils/common_widgets.dart';

class WelcomeScreen extends GetWidget<WelcomeController> {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.close,
            size: 28,
          ),
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            Wrap(
              direction: Axis.vertical,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                Text(
                  'Chúc Mừng',
                  style: AppTextStyle.normalTextStyle(fontSize: 24),
                ),
                Text(
                  'Email của bạn đã được xác minh\nbạn có thể thưởng thức trên VideO',
                  style: AppTextStyle.normalTextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            GestureDetector(
              onTap: controller.goToDashboard,
              child: redirectionButtonContainer(
                  title: 'Trải Nghiệm VediO',
                  width: MediaQuery.of(context).size.width - 32),
            ),
            const SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
