import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

class AuthMiddleware extends GetMiddleware {

  static bool isLoggedIn = false;

  @override
  RouteSettings? redirect(String? route) {

    if (isLoggedIn == false) {
      return const RouteSettings(name: '/');
    }

    return null;
  }
}
