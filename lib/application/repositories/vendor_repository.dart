import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/serveice/dio_client.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/urls.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_profile_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/transaction_report.dart';

@LazySingleton(as: IVendorRepository)
class VendorRepository implements IVendorRepository {
  final DioClient _dioClient;
  VendorRepository(this._dioClient);

  @override
  Future<Either<MainFailure, LoggedVendorDetailsResponse>>
      getLoggedVendorDetails() async {
    try {
      final res = await _dioClient.get(
        Urls.getLoggedVendorDetails,
        options: Options(headers: {
          'service-code': 'resto',
        }),
      );
      if (res.statusCode == 200) {
        final model = LoggedVendorDetailsResponse.fromJson(res.data);
        if (model.errorcode == 0) return Right(model);
        await sl<SharedPreferences>()
            .setString('slug', res.data?.service?.slug ?? '');
        return Left(MainFailure.serverFailure(
            errorMsg: model.errormessage ?? 'Unknown error'));
      }
      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, VendorTransactionReportResponse>>
      getVendorTransactionReport({
    required String startDate,
    required String endDate,
    required String serviceCode,
  }) async {
    try {
      final res = await _dioClient.get(
        Urls.getVendorsTransactionReport,
        options: Options(headers: {
          'service-code': serviceCode,
        }),
        queryParameters: {
          'start_date': startDate,
          'end_date': endDate,
        },
      );
      if (res.statusCode == 200) {
        final model = VendorTransactionReportResponse.fromJson(res.data);
        if (model.errorcode == 0) return Right(model);
        return Left(
            MainFailure.serverFailure(errorMsg: model.errormessage ?? ''));
      }
      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, bool>> logout({
    required String deviceId,
  }) async {
    try {
      final res = await _dioClient.post(
        Urls.logout,
        data: {
          'device_id': deviceId,
        },
      );
      if (res.statusCode == 200) {
        final err = res.data['errorcode'] as int? ?? 1;
        if (err == 0) return const Right(true);
        return Left(MainFailure.serverFailure(
            errorMsg: res.data['errormessage']?.toString() ?? 'Logout failed'));
      }
      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  Future<Either<MainFailure, bool>> changeVendorStatus({
    required int status,
    required String serviceCode,
  }) async {
    try {
      final res = await _dioClient.post(
        Urls.changeVendorStatus,
        data: {
          'status': status,
        },
        options: Options(headers: {
          'service-code': serviceCode,
        }),
      );
      if (res.statusCode == 200) {
        final err = res.data['errorcode'] as int? ?? 1;
        if (err == 0) return const Right(true);
        return Left(MainFailure.serverFailure(
            errorMsg: res.data['errormessage']?.toString() ??
                'Failed to change status'));
      }
      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }
}
