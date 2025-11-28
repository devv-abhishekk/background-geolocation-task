import 'package:task/core/widgets/custom_dialog.dart';
import 'package:task/core/widgets/custom_permission_dialog.dart';
import 'package:task/core/widgets/custom_sub_header_widget.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:toastification/toastification.dart';

extension Navigation on BuildContext {
  pop({dynamic values}) => Navigator.of(this).pop(values);

  popUntil(String routeName) {
    Navigator.of(this).popUntil(ModalRoute.withName(routeName));
  }

  Future<dynamic> pushNamed(String routeName, {Object? arguments}) async {
    dynamic value1;
    await Navigator.of(this).pushNamed(routeName, arguments: arguments).then((
      value,
    ) {
      value1 = value;
    });
    return value1;
  }

  pushNamedAndRemoveUntil(
    String routeName, {
    Object? arguments,
    RoutePredicate? predicate,
  }) {
    return Navigator.of(this).pushNamedAndRemoveUntil(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }

  Future<dynamic> pushReplacementNamed(
    String routeName, {
    Object? arguments,
  }) async {
    dynamic value1;
    await Navigator.of(
      this,
    ).pushReplacementNamed(routeName, arguments: arguments).then((value) {
      value1 = value;
    });
    return value1;
  }

  void hideKeyboard() {
    FocusScope.of(this).requestFocus(FocusNode());
    FocusScope.of(this).unfocus();
  }

  void showToast(String? message, {bool isSuccess = false}) {
    toastification.show(
      context: this,
      style: ToastificationStyle.fillColored,
      description: CustomSubHeaderWidget(
        message,
        textColor: AppColors.instance.white,
      ),
      alignment: Alignment.topCenter,
      type: isSuccess ? ToastificationType.success : ToastificationType.error,
      autoCloseDuration: const Duration(seconds: 5),
    );
  }

  void showSnackbar(String? message, {bool isSuccess = false}) {
    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text("$message"),
        behavior: SnackBarBehavior.floating,
        backgroundColor: isSuccess
            ? AppColors.instance.green
            : AppColors.instance.red,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  Future showAlertDialog({
    String? message,
    String? title,
    double? titleSize,
    String? cancelButtonText,
    Function? cancelButtonCallback,
    Function? okButtonCallback,
    String? imageSuccess,
    TextAlign? textAlign,
    TextAlign? textAlignTitle,
    String? okButtonText,
    bool isShowBottomSheet = false,
  }) {
    if (isShowBottomSheet) {
      return showModalBottomSheet(
        context: this,
        backgroundColor: AppColors.instance.white,
        builder: (context) {
          return CustomDialog(
            message: message,
            title: title,
            cancelButtonCallback: cancelButtonCallback,
            okButtonCallback: okButtonCallback,
            cancelButtonText: cancelButtonText,
            textAlign: textAlign,
            imageSuccess: imageSuccess,
            okButtonText: okButtonText,
          );
        },
      );
    } else {
      return showDialog(
        context: this,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            backgroundColor: AppColors.instance.white,
            surfaceTintColor: AppColors.instance.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 15,
              horizontal: 15,
            ),
            content: CustomDialog(
              message: message,
              title: title,
              cancelButtonCallback: cancelButtonCallback,
              okButtonCallback: okButtonCallback,
              cancelButtonText: cancelButtonText,
              textAlign: textAlign,
              imageSuccess: imageSuccess,
              okButtonText: okButtonText,
            ),
          );
        },
      );
    }
  }

  Future<void> showPermissionDialog({
    String? message,
    String? title,
    String? cancelButtonText,
    Function? cancelButtonCallback,
    Function? okButtonCallback,
    String? imageSuccess,
    TextAlign? textAlign,
    String? okButtonText,
    bool isShowBottomSheet = false,
    double? borderRadius,
    double? horizontalContentPadding,
    Color? imageColor,
    bool isDismiss = false,
  }) async {
    if (isShowBottomSheet) {
      return showModalBottomSheet(
        context: this,
        backgroundColor: AppColors.instance.white,
        builder: (context) {
          return PopScope(
            onPopInvokedWithResult: (didPop, result) => isDismiss,
            child: CustomPermissionDialog(
              message: message,
              title: title,
              cancelButtonCallback: cancelButtonCallback,
              okButtonCallback: okButtonCallback,
              cancelButtonText: cancelButtonText,
              textAlign: textAlign,
              imageSuccess: imageSuccess,
              okButtonText: okButtonText,
              isShowBottomSheet: isShowBottomSheet,
              imageColor: imageColor,
            ),
          );
        },
      );
    } else {
      return showDialog(
        context: this,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            backgroundColor: AppColors.instance.white,
            surfaceTintColor: AppColors.instance.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(borderRadius ?? 10),
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 15,
              horizontal: horizontalContentPadding ?? 10,
            ),
            content: CustomPermissionDialog(
              message: message,
              title: title,
              cancelButtonCallback: cancelButtonCallback,
              okButtonCallback: okButtonCallback,
              cancelButtonText: cancelButtonText,
              textAlign: textAlign,
              imageSuccess: imageSuccess,
              okButtonText: okButtonText,
              isShowBottomSheet: isShowBottomSheet,
              imageColor: imageColor,
            ),
          );
        },
      );
    }
  }
}

extension ColorOpacity on Color {
  Color commonOpacity(double value) {
    return withAlpha((value * 255).toInt());
  }
}
