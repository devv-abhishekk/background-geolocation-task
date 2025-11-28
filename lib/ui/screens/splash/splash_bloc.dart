import 'package:task/core/utils/app_singleton.dart';
import 'package:task/core/utils/app_utils.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/data/network/api_exception.dart';
import 'package:task/data/network/api_services.dart';
import 'package:task/ui/screens/splash/splash_state.dart';

class SplashBloc extends Cubit<SplashState> {
  final BuildContext context;
  SplashBloc(this.context) : super(SplashStartedState()) {
    appStarted();
  }

  void appStarted() async {
    Timer(const Duration(seconds: 2), () async {
      checkLogin(false);
    });
  }

  void checkLogin(bool isRetryClick) async {
    try {
      Map<String, dynamic> parameters = {
        "email": "NAV1003",
        "password": "Pp@1234567",
        "lng": 103.809024,
        "lat": 1.3565952,
        "browser_id": 3417089516,
      };
      var response = await ApiServices.instance.login(parameter: parameters);
      if (response.isSuccess) {
        AppSingleton.userModel = response.data;
        AppStrings.token = response.data?.token ?? "";
        goToHome();
      }
    } on CustomApiException catch (e) {
      if (e.message?.toLowerCase() == "invalid token" || e.statusCode == 401) {
      } else {
        showToast(AppStrings.errorMessage);
      }
    } catch (e) {
      safePrint(e);
      if (e.toString().contains("SocketException")) {
        emit(SplashErrorState(message: AppStrings.errorMessage));
      } else {
        showToast(e.toString());
      }
    }
  }

  void goToHome() {
    context.pushNamedAndRemoveUntil(AppRoutes.instance.home);
  }
}
