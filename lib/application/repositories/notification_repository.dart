import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/serveice/dio_client.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/urls.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/notification_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/repositories/i_profile_repository.dart';

@LazySingleton(as: INotificationRepository)
class NotificationRepository implements INotificationRepository {
  final DioClient _dioClient;

  NotificationRepository(this._dioClient);

  @override
  Future<Either<MainFailure, NotificationsResponse>> getNotifications() async {
    try {
      final res = await _dioClient.get(Urls.getUserNotifications);
      if (res.statusCode == 200) {
        final model = NotificationsResponse.fromJson(res.data);
        if (model.errorcode == 0) return Right(model);
        return Left(MainFailure.serverFailure(errorMsg: model.errormessage));
      }
      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }
}
