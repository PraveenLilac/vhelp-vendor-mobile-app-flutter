import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/order_counts.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_accept_reject_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_response.dart';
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
      final response = await _dioClient.get(
        Urls.getVendorOrderNotifications,
        options: Options(
          headers: {
            'service-code': serviceCode,
          },
        ),
      );

      if (response.statusCode == 200) {
        await sl<SharedPreferences>().setString('slug', serviceCode);
        final notificationResponse =
            VendorOrderNotificationResponseModel.fromJson(response.data);

        if (notificationResponse.isSuccess) {
          return Right(notificationResponse);
        } else {
          return Left(MainFailure.serverFailure(
            errorMsg: notificationResponse.errormessage,
          ));
        }
      } else {
        return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${response.statusCode}',
        ));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(
        errorMsg: 'Network error: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<MainFailure, OrderCounts>> getOrderCounts({
    required String serviceCode,
  }) async {
    try {
      final response = await _dioClient.get(
        Urls.getOrderCounts,
        options: Options(
          headers: {
            'service-code': serviceCode,
          },
        ),
      );

      if (response.statusCode == 200) {
        final orderCounts = OrderCounts.fromJson(response.data);
          return Right(orderCounts);
      } else {
        return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${response.statusCode}',
        ));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(
        errorMsg: 'Network error: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<MainFailure, VendorAcceptOrderResponseModel>>
      vendorAcceptOrRejectOrder({
    required String orderNotificationId,
    required String orderId,
    required String action,
  }) async {
    try {
      // ✅ Fetch token & service code internally
      final serviceCode = await sl<SharedPreferences>().getString('slug');
      final response = await _dioClient.post(
        Urls.vendorAcceptOrder,
        data: {
          "order_notification_id": orderNotificationId,
          "order_number": orderId,
          "action": action,
        },
        options: Options(
          headers: {
            'service-code': serviceCode ?? '',
          },
        ),
      );

      if (response.statusCode == 200) {
        final res = VendorAcceptOrderResponseModel.fromJson(response.data);

        if (res.errorcode == 0) {
          return Right(res);
        } else {
          return Left(MainFailure.serverFailure(
            errorMsg: res.errormessage,
          ));
        }
      } else {
        return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${response.statusCode}',
        ));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(
        errorMsg: 'Network error: ${e.toString()}',
      ));
    }
  }

  @override
  Future<Either<MainFailure, List<VendorOrderListResponse>>> getVendorMyOrders({
    required String status,
  }) async {
    try {
      final serviceCode = await sl<SharedPreferences>().getString('slug');
      final response = await _dioClient.post(
        Urls.vendorMyOrders,
        data: {"status": status},
        options: Options(
          headers: {
            'service-code': serviceCode ?? '',
          },
        ),
      );

      if (response.statusCode == 200) {
        // response.data['data'] is expected to be a List
        final List<dynamic> dataList = response.data['data'] ?? [];

        // Map each item to VendorOrderData
        final orders = dataList
            .map((orderJson) => VendorOrderListResponse.fromJson(orderJson))
            .toList();

        return Right(orders);
      } else {
        return Left(MainFailure.serverFailure(
            errorMsg: 'Server error: ${response.statusCode}'));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, String>> finishVendorOrder({
    required String orderNumber,
    required String workEndTime,
  }) async {
    try {
      final serviceCode = await sl<SharedPreferences>().getString('slug');
      final data = {
        "order_number": orderNumber,
        "work_end_time": workEndTime,
      };

      final response = await _dioClient.post(
        Urls.vendorFinishOrder,
        data: data,
        options: Options(
          headers: {
            'service-code': serviceCode ?? '',
          },
        ),
      );

      if (response.statusCode == 200) {
        final errorCode = response.data['errorcode'] ?? 1;
        final message = response.data['errormessage'] ?? 'Unknown error';

        if (errorCode == 0) {
          return Right(message); // Success message
        } else {
          return Left(MainFailure.serverFailure(errorMsg: message));
        }
      } else {
        return Left(MainFailure.serverFailure(
            errorMsg: 'Server error: ${response.statusCode}'));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, List<DeliveryPartnerModel>>>
      getDeliveryPartners() async {
    try {
      final serviceCode = await sl<SharedPreferences>().getString('slug');
      final response = await _dioClient.get(
        Urls.getDeliveryPartners,
        options: Options(
          headers: {
            'service-code': serviceCode ?? '',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['errorcode'] == 0) {
          final List<dynamic> partnerList = data['data'] ?? [];
          final partners =
              partnerList.map((e) => DeliveryPartnerModel.fromJson(e)).toList();
          return Right(partners);
        } else {
          return Left(
              MainFailure.serverFailure(errorMsg: data['errormessage']));
        }
      } else {
        return Left(MainFailure.serverFailure(
            errorMsg: 'Server error: ${response.statusCode}'));
      }
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, String>> assignDeliveryPartnerToOrder({
    required String orderNumber,
    required int deliveryPartnerId,
  }) async {
    try {
      final prefs = await sl<SharedPreferences>();
      final token = prefs.getString('token');
      final serviceCode = prefs.getString('slug');

      final response = await _dioClient.post(
        Urls.assignDeliveryPartnerToOrder,
        data: {
          'order_number': orderNumber,
          'delivery_partner_id': deliveryPartnerId,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'service-code': serviceCode ?? '',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final errorCode = data['errorcode'] ?? 1;
        final message = data['errormessage']?.toString() ?? 'Unknown error';
        if (errorCode == 0) {
          return Right(message);
        }
        return Left(MainFailure.serverFailure(errorMsg: message));
      }

      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${response.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }
}
