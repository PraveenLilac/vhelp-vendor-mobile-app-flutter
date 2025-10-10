import 'package:dartz/dartz.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/review_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/notification_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/transaction_report.dart';

abstract class IProfileRepository {
  Future<Either<MainFailure, VendorReviewsResponse>> getVendorReviews({
    required int vendorId,
    required String serviceCode,
  });
}

abstract class INotificationRepository {
  Future<Either<MainFailure, NotificationsResponse>> getNotifications();
}

abstract class IVendorRepository {
  Future<Either<MainFailure, LoggedVendorDetailsResponse>>
      getLoggedVendorDetails();
  Future<Either<MainFailure, VendorTransactionReportResponse>>
      getVendorTransactionReport({
    required String startDate,
    required String endDate,
    required String serviceCode,
  });
  Future<Either<MainFailure, bool>> logout({
    required String deviceId,
  });
  Future<Either<MainFailure, bool>> changeVendorStatus({
    required int status,
    required String serviceCode,
  });
}
