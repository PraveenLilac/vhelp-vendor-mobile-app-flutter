import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/login_request_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/user_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_registration_request_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_registration_response_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_authentication_facade.dart';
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

  @override
  Future<Either<MainFailure, Unit>> generateUserOtp({
    required String mobileNumber,
    required String userType,
  }) async {
    try {
      final response = await _dioClient.post(
        Urls.generateUserOtp,
        data: {
          'mobile_no': mobileNumber,
          'user_type': userType,
        },
      );

      if (response.statusCode == 200) {
        final errorcode = response.data['errorcode'] as int?;
        if (errorcode == 0) {
          return const Right(unit);
        } else {
          return Left(MainFailure.authenticationFailure(
            errorMsg: response.data['errormessage']?.toString() ??
                'OTP request failed',
          ));
        }
      }
      return Left(MainFailure.serverFailure(
        errorMsg: 'Server error: ${response.statusCode}',
      ));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, LoginResponseModel>> verifyUserOtp({
    required String mobileNumber,
    required String otp,
  }) async {
    try {
      final response = await _dioClient.post(
        Urls.verifyUserOtp,
        data: {
          'mobile_no': mobileNumber,
          'otp': otp,
        },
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
      }
      return Left(MainFailure.serverFailure(
        errorMsg: 'Server error: ${response.statusCode}',
      ));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, List<Map<String, dynamic>>>>
      getAllService() async {
    try {
      final response = await _dioClient.get(Urls.getAllService);
      if (response.statusCode == 200) {
        final body = response.data as Map<String, dynamic>;
        if ((body['errorcode'] as int?) == 0) {
          final List<dynamic> data = body['data'] ?? [];
          final list = data
              .map<Map<String, dynamic>>(
                  (e) => Map<String, dynamic>.from(e as Map))
              .toList();
          return Right(list);
        }
        return Left(MainFailure.serverFailure(
          errorMsg:
              body['errormessage']?.toString() ?? 'Failed to load services',
        ));
      }
      return Left(MainFailure.serverFailure(
        errorMsg: 'Server error: ${response.statusCode}',
      ));
    } catch (e) {
      return Left(MainFailure.serverFailure(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<MainFailure, VendorRegistrationResponseModel>> registerVendor(
    VendorRegistrationRequestModel request,
  ) async {
    try {
      FormData formData;
      
      if (request.logo != null) {
        // If there's a logo file, use FormData for multipart upload
        formData = FormData.fromMap({
          ...request.toFormFields(),
          'logo': await MultipartFile.fromFile(
            request.logo!.path,
            filename: 'logo.${request.logo!.path.split('.').last}',
          ),
        });
      } else {
        // If no logo, use regular form data
        formData = FormData.fromMap(request.toFormFields());
      }

      final response = await _dioClient.post(
        Urls.registerVendor,
        data: formData,
      );

      if (response.statusCode == 200) {
        final vendorResponse = VendorRegistrationResponseModel.fromJson(response.data);
        return Right(vendorResponse);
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
