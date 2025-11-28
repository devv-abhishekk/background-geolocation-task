import 'package:task/core/widgets/responsive.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/ui/screens/home/home_bloc.dart';
import 'package:task/ui/screens/home/widgets/home_mob_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => HomeBloc(context),
      child: const Responsive(mob: HomeMobScreen()),
    );
  }
}
