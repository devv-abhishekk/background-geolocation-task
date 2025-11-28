import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'widgets.dart';

class CustomLoadingWidget extends StatelessWidget {
  final Color? color;
  const CustomLoadingWidget({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Platform.isIOS
          ? CupertinoActivityIndicator(
              color: color ?? AppColors.instance.appColor)
          : CircularProgressIndicator(
              color: color ?? AppColors.instance.appColor),
    );
  }
}
