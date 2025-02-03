import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'common/network/dio_client.dart';

final getIt = GetIt.instance;

Future<void> initInject(prefs) async {

  getIt.registerLazySingleton<Dio>(() => Dio());

  getIt.registerLazySingleton<DioClient>(() => DioClient(getIt<Dio>()));

}
