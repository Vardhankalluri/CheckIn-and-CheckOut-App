import 'package:get/get.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final String empId = 'abcd';
  final String password = '1234';

  void login(String enteredId, String enteredPassword) {
    if (enteredId == empId && enteredPassword == password) {
      Get.offAllNamed(AppRoutes.dashboard);
    } else {
      Get.snackbar('Login Failed', 'Invalid Emp ID or Password');
    }
  }

  void updatePassword(String newPassword, String confirmPassword) {
    if (newPassword == confirmPassword && newPassword.isNotEmpty) {
      Get.snackbar('Success', 'Password updated (static only)');
      Get.offAllNamed(AppRoutes.login);
    } else {
      Get.snackbar('Error', 'Passwords do not match');
    }
  }
}
