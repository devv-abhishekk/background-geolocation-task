import 'package:flutter_foreground_task/ui/with_foreground_task.dart';
import 'package:task/core/widgets/widgets.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return WithForegroundTask(
      child: MaterialApp(
        title: AppStrings.instance.appName,
        theme: AppThemes.instance.of(context),
        debugShowCheckedModeBanner: false,
        routes: AppRoutes.instance.registerRoutes(),
      ),
    );
  }
}
