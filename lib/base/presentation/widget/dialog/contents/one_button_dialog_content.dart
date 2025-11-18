import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';
import 'package:flutter_base/config/styles/app_font_weight.dart';

class OneButtonDialogContent extends StatelessWidget {
  const OneButtonDialogContent({
    super.key,
    required this.child,
    required this.title,
    required this.onClick,
    this.colorButton,
    this.isDefault = true,
  });
  final Widget child;
  final String title;
  final VoidCallback onClick;
  final Color? colorButton;
  final bool isDefault;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 20, 8, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          child,
          if (isDefault) ...[
            const SizedBox(height: 14),
            const Divider(),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: onClick,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: AppFontSize.tiny,
                    color: colorButton ?? AppColor.colorDD1327,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }
}
