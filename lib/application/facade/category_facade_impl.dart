import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_inner_model.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import '../../application/core/serveice/dio_client.dart';
import '../../application/core/utils/urls.dart';
import '../../domain/core/failures/failures.dart';
import '../../domain/facade/i_category_facade.dart';

@LazySingleton(as: ICategoryFacade)
class CategoryFacadeImpl implements ICategoryFacade {
  final DioClient _dioClient;

  CategoryFacadeImpl(this._dioClient);

  @override
  Future<Either<MainFailure, CategoryResponseModel>>
      getCategoriesByVendor() async {
    try {
      final serviceCode = await sl<SharedPreferences>().getString('slug');
      final response = await _dioClient.get(
        Urls.getCategoriesByVendor,
        options: Options(
          headers: {
            'service-code': serviceCode,
          },
        ),
      );

      if (response.statusCode == 200) {
        final categoryResponse = CategoryResponseModel.fromJson(response.data);

        if (categoryResponse.isSuccess) {
          return Right(categoryResponse);
        } else {
          return Left(MainFailure.serverFailure(
            errorMsg: categoryResponse.errormessage!,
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
  Future<Either<MainFailure, CategoryModel>> storeCategory({
    int? id,
    required String title,
  }) async {
    try {
      final prefs = await sl<SharedPreferences>();
      final token = prefs.getString('token');
      final serviceCode = prefs.getString('slug');

      final response = await _dioClient.post(
        Urls.storeCategory,
        data: {
          "id": id ?? null,
          "title": title,
        },
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'service-code': serviceCode,
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['errorcode'] == 0 && data['data'] != null) {
          final category = CategoryModel.fromJson(data['data']);
          return Right(category);
        } else {
          return Left(MainFailure.serverFailure(
            errorMsg: data['errormessage'] ?? 'Failed to store category',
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
Future<Either<MainFailure, List<ProductResponseModel>>> getProducts({
  int? categoryId,
  bool isRecommended = false,
  bool isSpecialOffer = false,
  bool isMostBooked = false,
  bool isAddon = false,
  int? addonProductHeadId,
}) async {
  try {
    final prefs = await sl<SharedPreferences>();
    final token = prefs.getString('token');
    final serviceCode = prefs.getString('slug');

    final response = await _dioClient.get(
      Urls.getProducts,
      queryParameters: {
        'category_id': categoryId,
        'is_recommended': isRecommended,
        'is_special_offer': isSpecialOffer,
        'is_most_booked': isMostBooked,
        'is_addon': isAddon,
        'addon_product_head_id': addonProductHeadId,
      },
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'service-code': serviceCode,
        },
      ),
    );

    if (response.statusCode == 200) {
      final rawData = response.data;

      // If response.data is a list of ProductResponseModel JSON
      final List<ProductResponseModel> productResponses = (rawData as List<dynamic>)
          .map((e) => ProductResponseModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return Right(productResponses);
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
