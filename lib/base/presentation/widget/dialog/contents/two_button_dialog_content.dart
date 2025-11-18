import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_edge_insets.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';
import 'package:flutter_base/config/styles/app_font_weight.dart';

class TwoButtonDialogContent extends StatelessWidget {
  const TwoButtonDialogContent({
    super.key,
    required this.child,
    required this.titleLeft,
    required this.titleRight,
    required this.onClickLeft,
    required this.onClickRight,
    this.paddingChildren,
    this.alignment,
  });
  final Widget child;
  final String titleLeft;
  final String titleRight;
  final VoidCallback onClickLeft;
  final VoidCallback onClickRight;
  final EdgeInsetsGeometry? paddingChildren;
  final AlignmentGeometry? alignment;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 11),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: alignment ?? Alignment.center,
            child: Padding(
              padding: paddingChildren ??
                  (AppEdgeInsets.horizontal10 + AppEdgeInsets.vertical20),
              child: child,
            ),
          ),
          const Divider(
            height: 1,
            thickness: 1,
            color: AppColor.colorCED6DD,
          ),
          const SizedBox(
            height: 10,
          ),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: onClickLeft,
                    child: SizedBox(
                      height: 30,
                      child: Center(
                        child: Text(
                          titleLeft,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: AppFontSize.tiny,
                            color: AppColor.colorWhite,
                            fontWeight: AppFontWeight.semiBold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                  child: VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: AppColor.colorCED6DD,
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: onClickRight,
                    child: SizedBox(
                      height: 30,
                      child: Center(
                        child: Text(
                          titleRight,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: AppFontSize.tiny,
                            color: AppColor.colorDD1327,
                            fontWeight: AppFontWeight.semiBold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
