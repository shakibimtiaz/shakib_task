
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shakib_task/core/const/image_path.dart';
import '../controller/splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});
  final SplashScreenController controller = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;

    
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(child: Image.asset(ImagePath.appLogo, width: screenWidth * .3)),
    );
  }
}
