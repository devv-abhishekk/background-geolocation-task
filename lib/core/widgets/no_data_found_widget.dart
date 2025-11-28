import 'package:task/core/utils/app_images.dart';
import 'package:task/core/widgets/custom_sub_header_widget.dart';
import 'package:task/core/widgets/widgets.dart';

class NoDataFoundWidget extends StatelessWidget {
  final String? message;
  final String? subMessage;
  final Color? backgroundTopColor;
  final Color? backgroundBottomColor;
  final String? image;
  final Color? imageColor;
  final VoidCallback? onClick;
  final String? buttonText;
  const NoDataFoundWidget({
    super.key,
    this.message,
    this.subMessage,
    this.backgroundTopColor,
    this.backgroundBottomColor,
    this.image,
    this.onClick,
    this.buttonText,
    this.imageColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (image != null)
          CustomImageLoadWidget(
            imageUrl: image ?? AppImages.instance.noDataFound,
            height: 200,
          ),
        spaceVertical10,
        CustomHeaderWidget(
          message ?? "No data found",
          textSize: 24,
          textAlign: TextAlign.center,
          mainAxisAlignment: MainAxisAlignment.center,
        ),
        CustomSubHeaderWidget(
          subMessage,
          titleSize: 16,
          textAlign: TextAlign.center,
          textColor: AppColors.instance.textColor,
        ),
        if (onClick != null)
          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: CustomButtonWidget(
              title: "$buttonText",
              width: 229,
              onPressed: onClick!,
            ),
          ),
      ],
    );
  }
}
