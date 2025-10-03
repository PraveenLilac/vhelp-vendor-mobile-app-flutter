// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../../application/core/serveice/cloud_messageing_service.dart'
    as _i79;
import '../../../application/core/serveice/deep_link_serveice.dart' as _i431;
import '../../../application/core/serveice/dio_client.dart' as _i90;
import '../../../application/core/serveice/location_serveice/location_serveice.dart'
    as _i220;
import '../../../application/core/serveice/screenshot_scrveevice.dart'
    as _i1028;
import '../../../application/repositories/authentication_repository.dart'
    as _i778;
import '../../../application/repositories/notification_repository.dart'
    as _i198;
import '../../../application/repositories/profile_repository.dart' as _i995;
import '../../../application/repositories/vendor_repository.dart' as _i890;
import '../../repositories/i_authentication_repository.dart' as _i780;
import '../../repositories/i_profile_repository.dart' as _i943;
import '../base/run_safely.dart' as _i530;
import 'app_injection_module.dart' as _i975;
import 'local_notification_serveice.dart' as _i793;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final appInjectionModule = _$AppInjectionModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => appInjectionModule.pref(),
    preResolve: true,
  );
  await gh.factoryAsync<_i975.DownloadManager>(
    () => appInjectionModule.initDownloadManager(),
    preResolve: true,
  );
  await gh.factoryAsync<_i793.LocalNotification>(
    () => appInjectionModule.initLocalNotification(),
    preResolve: true,
  );
  gh.lazySingleton<_i530.RunSafely>(() => _i530.RunSafely());
  gh.lazySingleton<_i361.Dio>(() => appInjectionModule.dio);
  gh.lazySingleton<_i431.DeeplinkServeice>(
    () => appInjectionModule.deeplink,
    dispose: (i) => i.dispose(),
  );
  gh.lazySingleton<_i1028.ScreenshotService>(() => _i1028.ScreenshotService());
  gh.lazySingleton<_i220.GetUserCurrentUserPosition>(
      () => _i220.GetUserCurrentUserPosition());
  gh.lazySingleton<_i90.DioClient>(() => _i90.DioClient(gh<_i361.Dio>()));
  gh.lazySingleton<_i79.CloudMessageingService>(
      () => _i79.CloudMessageingService(gh<_i892.FirebaseMessaging>()));
  gh.lazySingleton<_i943.INotificationRepository>(
      () => _i198.NotificationRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i943.IProfileRepository>(
      () => _i995.ProfileRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i780.IAuthenticationRepository>(
      () => _i778.AuthenticationRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i943.IVendorRepository>(
      () => _i890.VendorRepository(gh<_i90.DioClient>()));
  return getIt;
}

class _$AppInjectionModule extends _i975.AppInjectionModule {}
