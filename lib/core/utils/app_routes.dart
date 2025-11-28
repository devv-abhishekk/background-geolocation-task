import 'package:task/core/widgets/widgets.dart';
import 'package:task/ui/screens/home/home_screen.dart';
import 'package:task/ui/screens/splash/splash_screen.dart';

class AppRoutes {
  static final AppRoutes instance = AppRoutes._internal();

  factory AppRoutes() {
    return instance;
  }
  AppRoutes._internal();

  final splash = '/';
  final home = 'home';

  Map<String, WidgetBuilder> registerRoutes() {
    return <String, WidgetBuilder>{
      splash: (context) => const SplashScreen(),
      home: (context) => const HomeScreen(),
    };
  }
}
