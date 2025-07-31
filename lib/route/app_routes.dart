
import 'package:get/get.dart';
import 'package:shakib_task/feature/splash_screen/screen/splash_screen.dart' show SplashScreen;

class AppRoute {
  static String splashScreen = '/splashScreen';


  static String getSplashScreen() => splashScreen;


  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => SplashScreen()),
  ];
}
