import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../application/core/serveice/deep_link_serveice.dart';
import '../../../application/core/utils/logger.dart';
import 'local_notification_serveice.dart';

@module
abstract class AppInjectionModule {
  @preResolve
  Future<SharedPreferences> pref() => SharedPreferences.getInstance();

  // @preResolve
  // Future<PermissionHandler> reqPermission() => PermissionHandler.initial();

  @preResolve
  Future<DownloadManager> initDownloadManager() => DownloadManager.init();

  @preResolve
  Future<LocalNotification> initLocalNotification() => LocalNotification.init();

  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  DeeplinkServeice get deeplink => DeeplinkServeice();
}

class PermissionHandler {
  static Future<PermissionHandler> request() async {
    await Permission.storage.request();
    await Permission.notification.request();
    await Permission.photos.request();
    await Permission.microphone.request();

    return PermissionHandler();
  }
}

class DownloadManager {
  static Future<DownloadManager> init() async {
    Logger.logWarning('Initializing Download Manager');
    // await FlutterDownloader.initialize(debug: true, ignoreSsl: true);
    return DownloadManager();
  }
}
