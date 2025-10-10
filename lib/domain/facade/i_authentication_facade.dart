import 'package:dartz/dartz.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';

import '../models/login_request_model.dart';
import '../models/user_model.dart';
import '../models/vendor_registration_request_model.dart';
import '../models/vendor_registration_response_model.dart';

abstract class IAuthenticationRepository {
  Future<Either<MainFailure, LoginResponseModel>> emailLogin(
    LoginRequestModel loginRequest,
  );
  Future<Either<MainFailure, Unit>> generateUserOtp({
    required String mobileNumber,
    required String userType,
  });

  Future<Either<MainFailure, LoginResponseModel>> verifyUserOtp({
    required String mobileNumber,
    required String otp,
  });

  Future<Either<MainFailure, List<Map<String, dynamic>>>> getAllService();

  Future<Either<MainFailure, VendorRegistrationResponseModel>> registerVendor(
    VendorRegistrationRequestModel request,
  );
}
