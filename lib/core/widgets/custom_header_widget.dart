import 'package:task/core/widgets/widgets.dart';

class CustomHeaderWidget extends StatelessWidget {
  final double? width;
  final String? title;
  final TextStyle? style;
  final double? textSize;
  final double? wordSpacing;
  final int? maxLines;
  final TextOverflow? ellipsis;
  final FontWeight? fontWeight;
  final String? imageRightAsset;
  final double? imageRightHeight;
  final double? imageRightWidth;
  final Color? imageRightColor;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;
  final TextAlign? textAlign;
  final double? imageGap;
  final Color? titleColor;
  final String? imageLeftAsset;
  final bool isShowDots;
  final double? imageLeftHeight;
  final double? imageLeftWidth;
  final Color? imageLeftColor;
  final Color? dotColor;
  final String? fontFamily;
  final double? rightImageGap;
  final VoidCallback? onClick;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final VoidCallback? onClickRightImageAsset;
  final double? lineHeight;
  final bool? isArb;

  const CustomHeaderWidget(
    this.title, {
    super.key,
    this.width,
    this.style,
    this.textSize,
    this.isArb = true,
    this.isShowDots = false,
    this.dotColor,
    this.mainAxisAlignment,
    this.imageRightWidth,
    this.imageRightHeight,
    this.wordSpacing = 0,
    this.imageRightColor,
    this.maxLines,
    this.ellipsis,
    this.textAlign,
    this.imageRightAsset,
    this.crossAxisAlignment,
    this.fontWeight,
    this.imageGap,
    this.titleColor,
    this.imageLeftAsset,
    this.imageLeftHeight,
    this.imageLeftWidth,
    this.imageLeftColor,
    this.fontFamily,
    this.rightImageGap,
    this.onClick,
    this.decoration,
    this.onClickRightImageAsset,
    this.decorationColor,
    this.lineHeight,
  });

  Widget _buildLeftImage() {
    return Padding(
      padding: EdgeInsets.only(left: imageGap ?? 5, right: rightImageGap ?? 5),
      child: CustomImageLoadWidget(
        imageUrl: imageLeftAsset!,
        width: imageLeftWidth ?? 14,
        height: imageLeftHeight ?? 18,
        borderColor: AppColors.instance.transparent,
        imageColor: imageLeftColor,
      ),
    );
  }

  Widget _buildTitleText(ThemeData theme) {
    return Text(
      title ?? "",
      maxLines: maxLines,
      overflow: ellipsis,
      textAlign: textAlign,
      style:
          style ??
          theme.textTheme.titleSmall!.copyWith(
            fontSize: textSize ?? 16,
            height: lineHeight ?? 1.5,
            fontWeight: fontWeight,
            wordSpacing: wordSpacing,
            fontFamily: fontFamily,
            decoration: decoration ?? TextDecoration.none,
            decorationColor: decorationColor ?? AppColors.instance.textColor,
            color: titleColor ?? AppColors.instance.textColor,
          ),
    );
  }

  Widget _buildRightImage() {
    return GestureDetector(
      onTap: onClickRightImageAsset,
      child: Padding(
        padding: EdgeInsets.only(left: imageGap ?? 5),
        child: CustomImageLoadWidget(
          imageUrl: imageRightAsset!,
          width: imageRightWidth ?? 16,
          height: imageRightHeight ?? 16,
          imageColor: imageRightColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return GestureDetector(
      onTap: onClick,
      child: SizedBox(
        width: width,
        child: Row(
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          children: [
            if (imageLeftAsset != null) _buildLeftImage(),

            if (isShowDots)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 3), // Center dot with text
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor ?? Colors.white, // Customize dot color
                ),
              ),
            Flexible(child: _buildTitleText(theme)),
            if (isShowDots)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(left: 5), // Center dot with text
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor ?? Colors.white, // Customize dot color
                ),
              ),
            if (imageRightAsset != null) _buildRightImage(),
          ],
        ),
      ),
    );
  }
}
