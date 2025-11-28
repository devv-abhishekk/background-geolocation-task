class AppImages {
  static final AppImages instance = AppImages._internal();

  factory AppImages() {
    return instance;
  }

  AppImages._internal();

  final String splashLogo = "assets/image/splash.png";
  final String splashLogo1 = "assets/images/splash_image1.png";
  final String background = "assets/images/background.png";
  final String placeholder = "assets/images/place_holder.jpg";
  final String iconBack = "assets/icons/iconBack.png";
  final String iconBackCircle = "assets/icons/iconCancelCircle.png";
  final String noDataFound = "assets/images/empty_notification.png";
  final String login = "assets/gif/login.json";
  final String locationIcon = "assets/image/locationIcon.png";
}
