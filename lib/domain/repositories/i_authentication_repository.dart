import 'package:dartz/dartz.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/failures/failures.dart';

import '../models/login_request_model.dart';
import '../models/user_model.dart';

abstract class IAuthenticationRepository {
  Future<Either<MainFailure, LoginResponseModel>> emailLogin(
    LoginRequestModel loginRequest,
  );
}
