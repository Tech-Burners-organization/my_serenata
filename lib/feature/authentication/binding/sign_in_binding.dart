import 'package:get/get.dart';
import 'package:my_serenata/feature/authentication/controller/sign_in_controller.dart';

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController> (() => LoginController());
  }
}