import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_base/config/styles/app_text_style.dart';
import 'package:flutter_base/domain/entity/signup_entity.dart';

BoxConstraints textFormFieldBoxConstraints(
    {double? minWidth,
    double? maxWidth,
    double? minHeight,
    double? maxHeight}) {
  return BoxConstraints(
    minWidth: minWidth ?? 50,
    maxWidth: maxWidth ?? 100,
    minHeight: minHeight ?? 50,
    maxHeight: maxHeight ?? 60,
  );
}

Widget redirectionButtonContainer({
  String? title,
  double? borderRadius,
  Color? color,
  double? width,
  double? height,
}) {
  return Container(
    height: height ?? 40,
    width: width ?? 100,
    alignment: Alignment.center,
    decoration: BoxDecoration(
        color: color ?? Colors.red,
        borderRadius: BorderRadius.circular(borderRadius ?? 4)),
    child: Text(title!, style: AppTextStyle.normalTextStyle()),
  );
}

List<SignupEntity> getStartWithEmail({required bool isEmail}) {
  List<SignupEntity> startWith = [];
  startWith.add(
    SignupEntity(
      keyboardType: TextInputType.name,
      isVisible: false,
      hintText: 'Nhập tên đăng nhập',
      labelText: 'Name',
    ),
  );
  if (isEmail) {
    startWith.add(
      SignupEntity(
        isVisible: false,
        labelText: 'Email',
        keyboardType: TextInputType.emailAddress,
        hintText: 'Nhập Email',
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
      ),
    );
  } else {
    startWith.add(
      SignupEntity(
        isVisible: false,
        labelText: 'Mobile Number',
        keyboardType: TextInputType.number,
        hintText: 'Nhập số điện thoại',
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
      ),
    );
  }

  startWith.add(
    SignupEntity(
      isVisible: true,
      keyboardType: TextInputType.visiblePassword,
      labelText: 'Password',
      hintText: 'Nhập mật khẩu',
    ),
  );
  return startWith;
} /*Icon(Icons.lock_rounded)*/
