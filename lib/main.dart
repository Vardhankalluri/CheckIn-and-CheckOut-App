import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:office_checkin_app/routes/screens/dashboard_screen.dart';
import 'package:office_checkin_app/routes/screens/forgot_password_screen.dart';
import 'package:office_checkin_app/routes/screens/login_screen.dart';
import 'package:office_checkin_app/routes/app_routes.dart';
import 'package:office_checkin_app/screens/dashboard_screen.dart';
import 'package:office_checkin_app/screens/forgot_password_screen.dart';
import 'package:office_checkin_app/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Login Demo',
      initialRoute: AppRoutes.login,
      getPages: [
        GetPage(name: AppRoutes.login, page: () => LoginScreen()),
        GetPage(name: AppRoutes.forgotPassword, page: () => ForgotPasswordScreen()),
        GetPage(name: AppRoutes.dashboard, page: () => const DashboardScreen()),
      ],
    );
  }
}
