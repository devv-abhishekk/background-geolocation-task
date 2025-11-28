import 'package:task/core/widgets/widgets.dart';

class CustomPermissionDialog extends StatelessWidget {
  final String? message;
  final String? title;
  final String? cancelButtonText;
  final Function? cancelButtonCallback;
  final Function? okButtonCallback;
  final String? okButtonText;
  final TextAlign? textAlign;
  final String? imageSuccess;
  final bool isShowBottomSheet;
  final Color? imageColor;

  const CustomPermissionDialog({
    super.key,
    this.message,
    this.title,
    this.cancelButtonCallback,
    this.cancelButtonText,
    this.textAlign,
    this.imageSuccess,
    this.okButtonCallback,
    this.okButtonText,
    this.isShowBottomSheet = false,
    this.imageColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isShowBottomSheet ? 10 : 0,
        horizontal: isShowBottomSheet ? 10 : 0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          spaceVertical20,
          if (imageSuccess != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: CustomImageLoadWidget(
                imageUrl: imageSuccess!,
                imageColor: imageColor,
                height: 130,
                width: 130,
              ),
            ),
          if (title != null) ...[
            CustomHeaderWidget(
              title ?? "",
              textSize: 24,
              fontWeight: FontWeight.w700,
              textAlign: TextAlign.center,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
            spaceVertical10,
          ],
          if (message != null)
            CustomHeaderWidget(
              message ?? "",
              fontWeight: FontWeight.w600,
              maxLines: 20,
              textAlign: textAlign ?? TextAlign.center,
              ellipsis: TextOverflow.ellipsis,
              titleColor: AppColors.instance.textColor,
              textSize: 17,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          spaceVertical40,
          CustomButtonWidget(
            title: okButtonText ?? "Done",
            textSize: 16,
            height: 48,
            onPressed: () async {
              Navigator.of(context).pop();
              if (okButtonCallback != null) {
                await okButtonCallback!();
              }
            },
          ),
          if (cancelButtonText != null)
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: CustomButtonWidget(
                title: cancelButtonText!,
                textSize: 16,
                height: 48,
                backgroundColor: AppColors.instance.white,
                textColor: AppColors.instance.textColor,
                borderColor: AppColors.instance.borderColor,
                onPressed: () async {
                  context.pop();
                  if (cancelButtonCallback != null) {
                    await cancelButtonCallback!();
                  }
                },
              ),
            ),
          spaceVerticalBottomForButton,
        ],
      ),
    );
  }
}
