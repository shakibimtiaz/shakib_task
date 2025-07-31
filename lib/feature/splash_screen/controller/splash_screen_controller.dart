import 'dart:async';
import 'package:get/get.dart';
import 'package:shakib_task/feature/form_list_page/screen/form_list_page.dart' show FormListPage;

class SplashScreenController extends GetxController {
  void checkIsLogin() async {
    Timer(const Duration(seconds: 3), () async {
      Get.offAll(()=> FormListPage()); 
    });
  }

  @override
  void onInit() {
    super.onInit();
    checkIsLogin();
  }
}
