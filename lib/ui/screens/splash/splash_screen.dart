import 'package:task/core/widgets/responsive.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/ui/screens/splash/splash_bloc.dart';
import 'package:task/ui/screens/splash/widgets/splash_mob_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SplashBloc>(
      create: (context) => SplashBloc(context),
      child: const Responsive(mob: SplashMobScreen()),
    );
  }
}
