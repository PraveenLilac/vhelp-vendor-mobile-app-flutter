import 'package:dartz/dartz.dart';
import '../core/failures/failures.dart';
import '../models/vendor_order_notification_model.dart';

abstract class IHomedataFacade {
  Future<Either<MainFailure, VendorOrderNotificationResponseModel>> getVendorOrderNotifications({
    
    required String serviceCode,
  });
}
