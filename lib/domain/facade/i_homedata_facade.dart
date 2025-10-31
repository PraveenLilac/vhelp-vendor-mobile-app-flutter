import 'package:dartz/dartz.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/order_counts.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_accept_reject_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_response.dart';
import '../core/failures/failures.dart';
import '../models/vendor_order_notification_model.dart';

abstract class IHomedataFacade {
  Future<Either<MainFailure, VendorOrderNotificationResponseModel>>
      getVendorOrderNotifications({
    required String serviceCode,
  });
  Future<Either<MainFailure, OrderCounts>> getOrderCounts({
    required String serviceCode,
  });
  Future<Either<MainFailure, VendorAcceptOrderResponseModel>>
      vendorAcceptOrRejectOrder({
    required String orderNotificationId,
    required String orderId,
    required String action,
  });
  Future<Either<MainFailure, List<VendorOrderListResponse>>> getVendorMyOrders({
    required String status,
  });
  Future<Either<MainFailure, String>> finishVendorOrder({
    required String orderNumber,
    required String workEndTime,
  });
   Future<Either<MainFailure, List<DeliveryPartnerModel>>> getDeliveryPartners();
  Future<Either<MainFailure, String>> assignDeliveryPartnerToOrder({
    required String orderNumber,
    required int deliveryPartnerId,
  });
}
