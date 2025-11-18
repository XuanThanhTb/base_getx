import 'package:flutter_base/base/presentation/base_controller.dart';
import 'package:flutter_base/config/routes/app_routes.dart';
import 'package:flutter_base/config/routes/route_navigation.dart';

class WelcomeController extends BaseController {
  void goToDashboard() {
    pushAndPop(AppRoutes.signIn);
  }
}
