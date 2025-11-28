import 'package:flutter/material.dart';
import 'package:task/core/utils/extensions.dart';

class AppColors {
  static final AppColors instance = AppColors._internal();

  factory AppColors() {
    return instance;
  }
  AppColors._internal();

  Color appColor = const Color(0xFF1597EF);
  Color appColor1 = const Color(0xFF004080);
  Color black = const Color(0xFF000000);
  Color red = const Color(0xFFDB3022);
  Color green = const Color(0xFF04a940);
  Color blue = Colors.blue;
  Color yellow = const Color(0xFFffc107);
  Color background = const Color(0xFFFFFFFF);
  Color background1 = const Color(0xFFf2f4ff);
  Color background2 = const Color(0xFF25253f);
  Color white = const Color(0xFFFFFFFF);
  Color textColor = const Color(0xFF282828);
  Color textColor1 = const Color(0xFFbcc9f5);
  Color textColor2 = const Color(0xFF8E8E8E);
  Color borderColor = const Color(0xFFDBDBDB);
  Color borderColor1 = const Color(0xFFd9dade);
  Color borderColor2 = const Color(0xFFC4C4C4);
  Color darkGray = const Color(0xFFDDDDDD);
  Color lightGray = const Color(0xFF9B9B9B);
  Color transparent = const Color(0x00000000);
  Color hintColor = const Color(0xFF9B9B9B);
  Color hintColor1 = const Color(0xFFF4F4F4);
  Color buttonColor = const Color(0xFF3063a4);
  Color buttonDisableColor = const Color(0xFF9B9B9B).commonOpacity(0.3);
  Color lightGrayUpload = const Color(0xFFFAFAFA);
  Color dividerColor = const Color(0xFFF4F2F2);
  Color backColor = const Color(0xffFBF8FF);
  Color editTextBackColor = const Color(0xfffbfcff);
  Color success = const Color(0xFFddf4e4);
  Color pending = const Color(0xFFf4f0d7);
  Color failed = const Color(0xFFfee9e4);
}
