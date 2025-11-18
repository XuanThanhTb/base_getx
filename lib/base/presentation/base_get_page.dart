import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class BaseGetPage extends GetPage {
  BaseGetPage({
    required super.name,
    required super.page,
    required Bindings super.binding,
    Transition? transition,
    Duration? transactionDuration,
  }) : super(
          customTransition: MyCustomTransaction(),
          transitionDuration: const Duration(milliseconds: 500),
        );
}

class MyCustomTransaction extends CustomTransition {
  @override
  Widget buildTransition(
      BuildContext context,
      Curve? curve,
      Alignment? alignment,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
      Widget child) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 1.0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(parent: animation, curve: Curves.fastOutSlowIn),
      ),
      child: child,
    );
  }
}
