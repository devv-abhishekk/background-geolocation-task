import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:task/core/widgets/widgets.dart';
import 'package:task/data/network/api_exception.dart';

class AppNetworkUtils {
  static final AppNetworkUtils instance = AppNetworkUtils.internal();
  AppNetworkUtils.internal();
  factory AppNetworkUtils() => instance;

  final JsonDecoder _decoder = const JsonDecoder();

  Future<dynamic> get({
    String? endPointUrl,
    String? customBaseUrl,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    final String baseUrl = customBaseUrl ?? AppStrings.baseUrl;
    final String url = endPointUrl != null ? '$baseUrl$endPointUrl' : baseUrl;

    final String queryString =
        body?.entries
            .map((entry) {
              return '${Uri.encodeComponent(entry.key)}=${Uri.encodeComponent(entry.value.toString())}';
            })
            .join('&') ??
        '';

    final String requestUrl = queryString.isNotEmpty
        ? '$url?$queryString'
        : url;

    Map<String, String> defaultHeaders = {
      'Content-Type': 'application/json',
      'deviceType': Platform.isAndroid
          ? 'android'
          : Platform.isIOS
          ? 'ios'
          : 'web',
      'Authorization': 'Bearer ${AppStrings.token}',
    };

    final mergedHeaders = headers != null
        ? {...defaultHeaders, ...headers}
        : defaultHeaders;

    safePrint("Request URL : $requestUrl Requested Header : $mergedHeaders");

    final response = await http.get(
      Uri.parse(requestUrl),
      headers: mergedHeaders,
    );

    safePrint("Response : ${response.statusCode}, ${response.body}");

    final jsonResponse = json.decode(response.body);
    final String message = jsonResponse['message'] ?? '';

    if (response.statusCode == 200) {
      return _decoder.convert(response.body);
    } else {
      throw CustomApiException(
        message.isNotEmpty ? message : AppStrings.errorMessage,
        statusCode: response.statusCode,
      );
    }
  }

  Future<dynamic> post({
    String? endPointUrl,
    Map<String, String>? headers,
    dynamic body,
    Encoding? encoding,
  }) async {
    final String url = endPointUrl != null
        ? '${AppStrings.baseUrl}$endPointUrl'
        : AppStrings.baseUrl;

    Map<String, String> defaultHeaders = {
      'Content-Type': 'application/json',
      'deviceType': Platform.isAndroid
          ? 'android'
          : Platform.isIOS
          ? 'ios'
          : 'web',
      'Authorization': 'Bearer ${AppStrings.token}',
    };

    final mergedHeaders = headers != null
        ? {...defaultHeaders, ...headers}
        : defaultHeaders;

    final String data = json.encode(body);
    safePrint("Request URL : $url , Request Data : $data");
    final response = await http.post(
      Uri.parse(url),
      body: data,
      headers: mergedHeaders,
      encoding: encoding,
    );

    safePrint("Response : ${response.statusCode}, ${response.body}");

    final Map<String, dynamic> jsonResponse = json.decode(response.body);
    final String message = jsonResponse['message'] ?? '';

    if (response.statusCode == 200) {
      return _decoder.convert(response.body);
    } else {
      throw CustomApiException(
        message.isNotEmpty ? message : AppStrings.errorMessage,
        statusCode: response.statusCode,
      );
    }
  }
}
