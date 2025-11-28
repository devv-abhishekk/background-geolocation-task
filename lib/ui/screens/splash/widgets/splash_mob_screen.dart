import 'package:task/core/utils/app_images.dart';
import 'package:task/core/widgets/custom_loading.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/ui/screens/error/error_screen.dart';
import 'package:task/ui/screens/splash/splash_bloc.dart';
import 'package:task/ui/screens/splash/splash_state.dart';

class SplashMobScreen extends StatelessWidget {
  const SplashMobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SplashBloc bloc = context.read<SplashBloc>();
    return Scaffold(
      body: BlocBuilder<SplashBloc, SplashState>(
        builder: (context, state) {
          if (state is SplashRetryState) {
            return const CustomLoadingWidget();
          }
          if (state is SplashErrorState) {
            return ErrorScreen(
              message: state.message,
              onRetry: () {
                bloc.checkLogin(true);
              },
            );
          }
          return CustomImageLoadWidget(
            imageUrl: AppImages.instance.splashLogo,
            height: double.infinity,
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
