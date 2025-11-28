import 'dart:isolate';

import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart' hide AndroidSettings;
import 'package:permission_handler/permission_handler.dart';
import 'package:task/core/utils/app_images.dart';
import 'package:task/core/utils/app_singleton.dart';
import 'package:task/core/utils/app_utils.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/data/models/selected_address_model.dart';
import 'package:task/data/network/api_exception.dart';
import 'package:task/data/network/api_services.dart';
import 'package:task/ui/repository/address_repository.dart';
import 'package:task/ui/screens/home/home_state.dart';

class HomeBloc extends Cubit<HomeState> {
  BuildContext context;
  late AddressRepository addressRepository;
  bool isPermissionDenied = false;
  bool isSettingsOpened = false;
  ReceivePort? _receivePort;

  StreamSubscription<Position>? _positionSubscription;

  HomeBloc(this.context) : super(HomeStartedState());
  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _stopForegroundTask();
    return super.close();
  }

  void initialData() async {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'location_channel',
        channelName: 'Location Tracking',
        channelDescription: 'This notification appears when location is active',
        channelImportance: NotificationChannelImportance.LOW,
        priority: NotificationPriority.LOW,
        iconData: NotificationIconData(
          resType: ResourceType.mipmap,
          resPrefix: ResourcePrefix.ic,
          name: 'launcher',
        ),
      ),
      iosNotificationOptions: const IOSNotificationOptions(
        showNotification: true,
        playSound: false,
      ),
      foregroundTaskOptions: const ForegroundTaskOptions(
        interval: 2000, // 2 sec interval
        isOnceEvent: false,
        autoRunOnBoot: true,
        allowWakeLock: true,
        allowWifiLock: true,
      ),
    );
    startForegroundTask();
    emit(HomeLoadedState());
  }

  Future<void> _initForegroundTask() async {
    _receivePort = FlutterForegroundTask.receivePort;
    _receivePort?.listen((message) {
      if (message is Map) {
        emit(HomeRefreshState());
        double lat = message['lat'];
        double lng = message['lng'];
        DateTime now = DateTime.now();
        safePrint("Location = $lat $lng Time - $now");
        AppSingleton.selectedObj = SelectedAddressModel(lat: lat, lng: lng);
        saveData();
        emit(HomeLoadedState());
      }
    });
  }

  Future<void> startForegroundTask() async {
    if (!await FlutterForegroundTask.isRunningService) {
      initialData();
    }

    bool isRunning = await FlutterForegroundTask.isRunningService;

    if (!isRunning) {
      await FlutterForegroundTask.startService(
        notificationTitle: 'Tracking Location',
        notificationText: 'Starting...',
        callback: startCallback,
      );
    }

    _initForegroundTask();
  }

  Future<void> _stopForegroundTask() async {
    await FlutterForegroundTask.stopService();
  }

  void saveData() async {
    try {
      Map<String, dynamic> parameters = {};
      parameters['user_id'] = AppSingleton.userModel?.id;
      parameters['lat'] = AppSingleton.selectedObj?.lat;
      parameters['lng'] = AppSingleton.selectedObj?.lng;
      var response = await ApiServices.instance.location(parameter: parameters);
      if (response.isSuccess) {
        showToast(
          response.message,
          gravity: ToastGravity.BOTTOM,
          isSuccess: true,
        );
        emit(HomeLoadedState());
      } else {
        emit(HomeErrorState(response.message));
      }
    } on CustomApiException catch (e) {
      if (e.statusCode == 403) {
        return;
      }
      emit(HomeErrorState(e.message));
    } catch (e) {
      safePrint(e);
      emit(HomeErrorState(AppStrings.errorMessage));
    }
  }

  Future<void> showDialog() async {
    context.showPermissionDialog(
      imageSuccess: AppImages.instance.locationIcon,
      message:
          "You have permanently denied location access. Please enable location permissions",
      title: "Enable Your Location",
      okButtonText: "Enable Location",
      borderRadius: 24,
      horizontalContentPadding: 35,
      okButtonCallback: () async {
        isSettingsOpened = true;
        openAppSettings();
      },
    );
  }

  Future<void> checkPermission() async {
    PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      initialData();
    } else {
      _requestPermission();
    }
  }

  Future<void> _requestPermission() async {
    PermissionStatus status = await Permission.location.request();
    if (status.isGranted) {
      initialData();
    } else if (status.isDenied) {
      showPermissionTryAgainDialog();
    } else if (status.isPermanentlyDenied || status.isRestricted) {
      showDialog();
    } else {
      showDialog();
    }
  }

  void showPermissionTryAgainDialog() {
    context.showPermissionDialog(
      imageSuccess: AppImages.instance.locationIcon,
      imageColor: AppColors.instance.appColor,
      message: "This app needs access to your location to function properly.",
      title: "Permission Required",
      okButtonText: "Try Again",
      borderRadius: 24,
      horizontalContentPadding: 35,
      okButtonCallback: () {
        _requestPermission();
      },
    );
  }
}

@pragma('vm:entry-point')
void startCallback() {
  FlutterForegroundTask.setTaskHandler(LocationTaskHandler());
}

class LocationTaskHandler extends TaskHandler {
  @override
  void onStart(DateTime timestamp, SendPort? sendPort) {}

  @override
  void onRepeatEvent(DateTime timestamp, SendPort? sendPort) async {
    try {
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      double lat = pos.latitude;
      double lng = pos.longitude;
      sendPort?.send({'lat': lat, 'lng': lng});
    } catch (e) {
      await FlutterForegroundTask.updateService(
        notificationTitle: 'Tracking Location',
        notificationText: 'Error: $e',
      );
    }
  }

  @override
  void onDestroy(DateTime timestamp, SendPort? sendPort) {
    safePrint("Background Location: ${timestamp.day}");
  }
}
