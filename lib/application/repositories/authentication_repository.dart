import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/login_request_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/user_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/repositories/i_authentication_repository.dart';
import '../../application/core/serveice/dio_client.dart';
import '../../application/core/utils/urls.dart';

@LazySingleton(as: IAuthenticationRepository)
class AuthenticationRepository implements IAuthenticationRepository {
  final DioClient _dioClient;

  AuthenticationRepository(this._dioClient);

  @override
  Future<Either<MainFailure, LoginResponseModel>> emailLogin(
    LoginRequestModel loginRequest,
  ) async {
    try {
      final response = await _dioClient.post(
        Urls.emailLogin,
        data: loginRequest.toJson(),
      );

      if (response.statusCode == 200) {
        final loginResponse = LoginResponseModel.fromJson(response.data);

        if (loginResponse.errorcode == 0) {
          return Right(loginResponse);
        } else {
          return Left(MainFailure.authenticationFailure(
            errorMsg: loginResponse.errormessage,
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
}
