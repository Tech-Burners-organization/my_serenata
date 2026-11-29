import 'package:get/get.dart';
import 'package:my_serenata/feature/authentication/controller/signup_controller.dart';


class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController> (() => SignUpController());
  }
}