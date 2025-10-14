import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/logger.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_category_facade.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ICategoryFacade _categoryFacade;

  CategoryBloc(this._categoryFacade) : super(CategoryState.initial()) {
    on<GetCategoriesByVendor>(_onGetCategoriesByVendor);
    on<ClearCategories>(_onClearCategories);
  }

  Future<void> _onGetCategoriesByVendor(
    GetCategoriesByVendor event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      categoryStatus: CategoryStatus.loading,
      errorMessage: null,
    ));

    final result = await _categoryFacade.getCategoriesByVendor();

    result.fold(
      (failure) {
        Logger.logError(
            'CategoryBloc: Failed to get categories - ${failure.errorMsg}');
        emit(state.copyWith(
          categoryStatus: CategoryStatus.error,
          errorMessage: failure.errorMsg,
        ));
      },
      (categoryResponse) {
        Logger.logInfo(
            'CategoryBloc: Successfully fetched ${categoryResponse.data.length} categories');

        // Separate parent and child categories
        final parentCategories = categoryResponse.data
            .where((category) => category.isParentCategory)
            .toList();

        final childCategories = categoryResponse.data
            .where((category) => !category.isParentCategory)
            .toList();

        emit(state.copyWith(
          categoryStatus: CategoryStatus.success,
          categories: categoryResponse.data,
          parentCategories: parentCategories,
          childCategories: childCategories,
          errorMessage: null,
        ));
      },
    );
  }

  void _onClearCategories(
    ClearCategories event,
    Emitter<CategoryState> emit,
  ) {
    Logger.logInfo('CategoryBloc: Clearing categories');
    emit(CategoryState.initial());
  }
}

// Extension methods for easier access to filtered categories
extension CategoryStateX on CategoryState {
  /// Get active categories only
  List<CategoryModel> get activeCategories =>
      categories.where((category) => category.isActive).toList();

  /// Get categories that should show in first six
  List<CategoryModel> get firstSixCategories => categories
      .where((category) => category.showInFirstSixCategories)
      .toList();

  /// Get approved categories only
  List<CategoryModel> get approvedCategories =>
      categories.where((category) => category.isApproved).toList();

  /// Get active parent categories
  List<CategoryModel> get activeParentCategories =>
      parentCategories.where((category) => category.isActive).toList();

  /// Get active child categories
  List<CategoryModel> get activeChildCategories =>
      childCategories.where((category) => category.isActive).toList();

  /// Get child categories for a specific parent
  List<CategoryModel> getChildCategoriesForParent(int parentId) =>
      childCategories
          .where((category) => category.parentId == parentId)
          .toList();

  /// Check if categories are loaded and available
  bool get hasCategoriesLoaded =>
      categoryStatus == CategoryStatus.success && categories.isNotEmpty;

  /// Check if currently loading
  bool get isLoading => categoryStatus == CategoryStatus.loading;

  /// Check if there's an error
  bool get hasError => categoryStatus == CategoryStatus.error;

  /// Check if no categories found
  bool get isEmpty =>
      categoryStatus == CategoryStatus.success && categories.isEmpty;
}
