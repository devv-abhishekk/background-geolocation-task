class AppStrings {
  static final AppStrings instance = AppStrings._internal();

  factory AppStrings() {
    return instance;
  }

  AppStrings._internal();

  final String appName = "Assignment";
  static const String baseUrl = "https://api.helixtahr.com/api/v1/";
  static String token = "";

  static String errorMessage =
      "Unable to load data. Click on retry to refresh or check your internet connection";
  static String noInternetMessage =
      "No Internet connection, Please connect to internet and try again";
  String userId = "userId";
  String userToken = "userToken";
  String fullName = "fullName";
}
