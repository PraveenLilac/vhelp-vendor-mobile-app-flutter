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

import '../../../application/bloc/category_bloc/category_bloc.dart' as _i382;
import '../../../application/bloc/home_data_bloc/home_data_bloc.dart' as _i684;
import '../../../application/core/serveice/cloud_messageing_service.dart'
    as _i79;
import '../../../application/core/serveice/deep_link_serveice.dart' as _i431;
import '../../../application/core/serveice/dio_client.dart' as _i90;
import '../../../application/core/serveice/location_serveice/location_serveice.dart'
    as _i220;
import '../../../application/core/serveice/screenshot_scrveevice.dart'
    as _i1028;
import '../../../application/facade/category_facade_impl.dart' as _i9;
import '../../../application/facade/homedata_facade_impl.dart' as _i602;
import '../../../application/repositories/i_authentication_facade_impl.dart'
    as _i956;
import '../../../application/repositories/i_profile_facade_impl.dart' as _i212;
import '../../../application/repositories/notification_repository.dart'
    as _i198;
import '../../../application/repositories/vendor_repository.dart' as _i890;
import '../../facade/i_authentication_facade.dart' as _i756;
import '../../facade/i_category_facade.dart' as _i832;
import '../../facade/i_homedata_facade.dart' as _i432;
import '../../facade/i_profile_facade.dart' as _i469;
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
  gh.lazySingleton<_i756.IAuthenticationRepository>(
      () => _i956.AuthenticationRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i832.ICategoryFacade>(
      () => _i9.CategoryFacadeImpl(gh<_i90.DioClient>()));
  gh.lazySingleton<_i469.IVendorRepository>(
      () => _i890.VendorRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i469.INotificationRepository>(
      () => _i198.NotificationRepository(gh<_i90.DioClient>()));
  gh.lazySingleton<_i79.CloudMessageingService>(
      () => _i79.CloudMessageingService(gh<_i892.FirebaseMessaging>()));
  gh.lazySingleton<_i469.IProfileRepository>(
      () => _i212.ProfileRepository(gh<_i90.DioClient>()));
  gh.factory<_i382.CategoryBloc>(
      () => _i382.CategoryBloc(gh<_i832.ICategoryFacade>()));
  gh.lazySingleton<_i432.IHomedataFacade>(
      () => _i602.HomedataFacadeImpl(gh<_i90.DioClient>()));
  gh.factory<_i684.HomeDataBloc>(
      () => _i684.HomeDataBloc(gh<_i432.IHomedataFacade>()));
  return getIt;
}

class _$AppInjectionModule extends _i975.AppInjectionModule {}
