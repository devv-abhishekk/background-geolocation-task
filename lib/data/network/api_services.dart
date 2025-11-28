import 'package:task/core/config/app_constants.dart';
import 'package:task/data/models/user_model.dart';
import 'package:task/data/network/api_responses.dart';
import 'package:task/data/network/app_network.dart';

class ApiServices {
  static final ApiServices instance = ApiServices.internal();

  ApiServices.internal();

  factory ApiServices() => instance;

  Future<ApiResponse<UserModal>> login({
    required Map<String, dynamic> parameter,
  }) {
    return AppNetworkUtils.instance
        .post(endPointUrl: AppConstants.login, body: parameter)
        .then((dynamic res) {
          return ApiResponse<UserModal>.fromJson(
            res,
            (data) => UserModal.fromJson(data),
          );
        });
  }

  Future<ApiResponse<UserModal>> location({
    required Map<String, dynamic> parameter,
  }) {
    return AppNetworkUtils.instance
        .post(endPointUrl: AppConstants.location, body: parameter)
        .then((dynamic res) {
          return ApiResponse<UserModal>.fromJson(
            res,
            (data) => UserModal.fromJson(data),
          );
        });
  }
}
