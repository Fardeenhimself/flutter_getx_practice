import 'package:get/get.dart';

class CounterController extends GetxController {
  //var count = 0.obs; if we want to use Obx we have to declare like var and .obs

  int count =
      0; // For following null safety, we use GetBuilder, and we can use our declarative variables.

  void increment() {
    count++;
    update(); // only to be used for getbuilder. Not for obs
  }
}
