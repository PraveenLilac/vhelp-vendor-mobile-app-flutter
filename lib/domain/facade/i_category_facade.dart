import 'package:dartz/dartz.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_inner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/product_detail_model.dart';
import '../core/failures/failures.dart';

abstract class ICategoryFacade {
  /// Get categories by vendor
  /// Requires Bearer token in headers and service-code (slug)
  Future<Either<MainFailure, CategoryResponseModel>> getCategoriesByVendor();
  Future<Either<MainFailure, CategoryModel>> storeCategory({
    int? id,
    required String title,
  });
  Future<Either<MainFailure, List<ProductResponseModel>>> getProducts({
    int? categoryId,
    bool isRecommended,
    bool isSpecialOffer,
    bool isMostBooked,
    bool isAddon,
    int? addonProductHeadId,
  });
  Future<Either<MainFailure?, String>> markOutOfStockProduct(
      {required int productHeadId});
  Future<Either<MainFailure?, String>> changeStatusProduct(
      {required int productHeadId});
  Future<Either<MainFailure, ProductDetailResponseModel>> getAProduct({
    required int id,
  });

  Future<Either<MainFailure, String>> storeProduct({
    required Map<String, dynamic> body,
  });
}
