import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/serveice/dio_client.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/urls.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/review_models.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/repositories/i_profile_repository.dart';

@LazySingleton(as: IProfileRepository)
class ProfileRepository implements IProfileRepository {
  final DioClient _dioClient;

  ProfileRepository(this._dioClient);

  @override
  Future<Either<MainFailure, VendorReviewsResponse>> getVendorReviews({
    required int vendorId,
    required String serviceCode,
  }) async {
    try {
      final res = await _dioClient.get(
        Urls.getReviewsForVendors,
        queryParameters: {
          'vendor_id': vendorId,
        },
        options: Options(headers: {
          'service-code': serviceCode,
        }),
      );

      if (res.statusCode == 200) {
        final model = VendorReviewsResponse.fromJson(res.data);
        if (model.errorcode == 0) {
          return Right(model);
        } else {
          return Left(MainFailure.serverFailure(errorMsg: model.errormessage));
        }
      }

      return Left(MainFailure.serverFailure(
          errorMsg: 'Server error: ${res.statusCode}'));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }
}
