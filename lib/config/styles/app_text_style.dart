import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';

class AppTextStyle {
  static TextStyle normalTextStyle(
      {Color? color,
      double? fontSize,
      FontWeight? fontWeight,
      FontStyle? fontStyle}) {
    return TextStyle(
        color: color ?? AppColor.colorBlack,
        fontSize: fontSize ?? AppFontSize.normal,
        fontWeight: fontWeight ?? FontWeight.bold,
        fontFamily: 'Regular');
  }
}
