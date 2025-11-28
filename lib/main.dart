import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:task/app_bloc_observers.dart';
import 'package:task/core/widgets/http_overrides.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/data/local/pref/app_preference.dart';
import 'package:task/ui/my_app.dart';
import 'package:task/ui/screens/home/home_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  AppPreferences.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  Bloc.observer = AppBlocObservers();
  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => HomeBloc(context))],
      child: const MyApp(),
    ),
  );
}
