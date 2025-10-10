import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/logger.dart';
import '../../application/core/serveice/dio_client.dart';
import '../../application/core/utils/urls.dart';
import '../../domain/core/failures/failures.dart';
import '../../domain/facade/i_homedata_facade.dart';
import '../../domain/models/vendor_order_notification_model.dart';

@LazySingleton(as: IHomedataFacade)
class HomedataFacadeImpl implements IHomedataFacade {
  final DioClient _dioClient;

  HomedataFacadeImpl(this._dioClient);

  @override
  Future<Either<MainFailure, VendorOrderNotificationResponseModel>>
      getVendorOrderNotifications({
    required String serviceCode,
  }) async {
    try {
      // 🧩 Debug Start
      debugPrint('🔹 [getVendorOrderNotifications] API Call Started');
      debugPrint('🟦 Service Code: $serviceCode');
      debugPrint('🌐 Endpoint: ${Urls.getVendorOrderNotifications}');
      // 🧩 Debug End

      final response = await _dioClient.get(
        Urls.getVendorOrderNotifications,
        options: Options(
          headers: {
            'service-code': serviceCode,
          },
        ),
      );

      // 🧩 Response Debug
      debugPrint('📥 [API Response] Status Code: ${response.statusCode}');
      debugPrint('📦 Response Data: ${response.data}');

      if (response.statusCode == 200) {
        final notificationResponse =
            VendorOrderNotificationResponseModel.fromJson(response.data);

        // 🧩 Parsed Model Debug
        debugPrint('✅ isSuccess: ${notificationResponse.isSuccess}');
        debugPrint('📝 Error Message: ${notificationResponse.errormessage}');
        debugPrint(
            '🔸 Notifications Count: ${notificationResponse.data?.length ?? 0}');

        if (notificationResponse.isSuccess) {
          debugPrint('🎉 [Success] Vendor notifications fetched successfully');
          return Right(notificationResponse);
        } else {
          debugPrint(
              '⚠️ [Failure] Server responded with error: ${notificationResponse.errormessage}');
          return Left(MainFailure.serverFailure(
            errorMsg: notificationResponse.errormessage,
          ));
        }
      } else {
        debugPrint('🚨 [Server Error] Status: ${response.statusCode}');
        return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${response.statusCode}',
        ));
      }
    } catch (e, stack) {
      debugPrint('❌ [Exception] ${e.toString()}');
      debugPrint('🧠 Stacktrace: $stack');
      return Left(MainFailure.serverFailure(
        errorMsg: 'Network error: ${e.toString()}',
      ));
    }
  }
}
