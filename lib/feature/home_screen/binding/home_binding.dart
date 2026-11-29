import 'package:get/get.dart';
import 'package:my_serenata/feature/home_screen/controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(),);
  }
}