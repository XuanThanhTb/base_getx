import 'package:flutter/material.dart';
import 'package:flutter_base/config/styles/app_color.dart';
import 'package:flutter_base/config/styles/app_font_size.dart';

class AlertDialogContent extends StatelessWidget {
  const AlertDialogContent({
    super.key,
    required this.child,
    required this.titleRight,
    required this.onClickRight,
  });
  final Widget child;
  final String titleRight;
  final VoidCallback onClickRight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(23, 14, 23, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          child,
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: onClickRight,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Text(
                  titleRight,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: AppFontSize.tiny,
                    color: AppColor.colorDD1327,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
