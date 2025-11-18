import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_edge_insets.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';
import 'package:flutter_base/config/styles/app_font_weight.dart';

class CustomSnackBar extends StatelessWidget {
  final String message;
  final EdgeInsets marginBottom;
  final EdgeInsets marginHorizontal;
  final Color backgroundColor;
  final Widget? icon;
  final bool isError;

  const CustomSnackBar({
    super.key,
    required this.message,
    required this.marginBottom,
    required this.marginHorizontal,
    this.backgroundColor = AppColor.colorDAF0E3,
    this.icon,
    this.isError = true,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: Container(
        width: double.infinity,
        margin: marginBottom + marginHorizontal,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: backgroundColor,
            boxShadow: [
              BoxShadow(
                offset: const Offset(8, 8),
                blurRadius: 10,
                color: AppColor.color12181D.withOpacity(0.08),
              ),
              BoxShadow(
                offset: const Offset(-8, -8),
                blurRadius: 10,
                color: AppColor.color12181D.withOpacity(0.08),
              ),
            ],
          ),
          child: Padding(
            padding: AppEdgeInsets.all14,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // isError
                //     ? const SizedBox()
                //     : SvgPicture.asset(
                //         ImagePaths.icChecked,
                //         color: AppColor.color3AA76D,
                //       ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(
                      fontSize: AppFontSize.tiny,
                      color:
                          isError ? AppColor.colorWhite : AppColor.color161616,
                      fontWeight: AppFontWeight.regular,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
