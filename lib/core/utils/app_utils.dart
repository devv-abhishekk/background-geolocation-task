// ignore_for_file: use_build_context_synchronously

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:task/core/widgets/widgets.dart';

void showToast(
  String? message, {
  bool isSuccess = false,
  ToastGravity? gravity,
}) {
  Fluttertoast.cancel();
  Fluttertoast.showToast(
    msg: "$message",
    toastLength: Toast.LENGTH_SHORT,
    timeInSecForIosWeb: 1,
    gravity: gravity ?? ToastGravity.TOP,
    backgroundColor: isSuccess
        ? AppColors.instance.green
        : AppColors.instance.red,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

Future<bool> isInternetConnected() async {
  final List<ConnectivityResult> connectivityResult = await (Connectivity()
      .checkConnectivity());
  return connectivityResult.contains(ConnectivityResult.mobile) ||
      connectivityResult.contains(ConnectivityResult.wifi);
}
