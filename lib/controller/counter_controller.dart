import 'package:get_x/get.dart';

class CounterController extends GetxController {
  final count = 0.obs;
  increement() => count.value++;
  decreement() => count.value--;
  reset() => count.value = 0;
}
