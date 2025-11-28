import 'package:task/core/utils/app_images.dart';
import 'package:task/core/widgets/widgets.dart';

class ErrorScreen extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;
  const ErrorScreen({super.key, this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageLoadWidget(
              imageUrl: AppImages.instance.login,
              height: 200,
            ),
            spaceVertical10,
            CustomHeaderWidget(
              message,
              textAlign: TextAlign.center,
              mainAxisAlignment: MainAxisAlignment.center,
              maxLines: 10,
              textSize: 20,
            ),
            spaceVertical20,
            CustomButtonWidget(
              title: "Retry",
              onPressed: onRetry != null ? onRetry! : () {},
            ),
          ],
        ),
      ),
    );
  }
}
