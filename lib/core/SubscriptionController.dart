import 'package:get/get.dart';
// ignore: file_names
// ignore: file_names

class SubscriptionController extends GetxController {
  var selectedIndex = (-1).obs; 
  void selectPlan(int index) => selectedIndex.value = index;
  bool get isReady => selectedIndex.value != -1;
}