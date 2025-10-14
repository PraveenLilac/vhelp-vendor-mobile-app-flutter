import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/logger.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_inner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_category_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';

part 'category_event.dart';
part 'category_state.dart';
part 'category_bloc.freezed.dart';

@injectable
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final ICategoryFacade _categoryFacade;

  CategoryBloc(this._categoryFacade) : super(CategoryState.initial()) {
    on<GetCategoriesByVendor>(_onGetCategoriesByVendor);
    on<ClearCategories>(_onClearCategories);
    on<StoreCategory>(_onStoreCategory);
    on<GetProducts>(_onGetProducts);
  }
  Future<void> _onGetProducts(
    GetProducts event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(categoryStatusInner: CategoryStatusInner.loading));

    final result = await _categoryFacade.getProducts(
      categoryId: event.categoryId,
      isRecommended: event.isRecommended ?? false,
      isSpecialOffer: event.isSpecialOffer ?? false,
      isMostBooked: event.isMostBooked ?? false,
      isAddon: event.isAddon ?? false,
      addonProductHeadId: event.addonProductHeadId,
    );

    result.fold(
      (failure) {
        Logger.logError(
            'CategoryBloc: Failed to get products - ${failure.errorMsg}');
        showCustomSnackBar(text: failure.errorMsg, isError: true);
        emit(state.copyWith(
          categoryStatusInner: CategoryStatusInner.error,
          errorMessage: failure.errorMsg,
        ));
      },
      (productResponse) {
        emit(state.copyWith(
          categoryStatusInner: CategoryStatusInner.success,
          products: productResponse,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onStoreCategory(
    StoreCategory event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(categoryStatus: CategoryStatus.loading));

    final result = await _categoryFacade.storeCategory(
      id: event.id,
      title: event.title,
    );

    result.fold(
      (failure) {
        Logger.logError(
            'CategoryBloc: Failed to store category - ${failure.errorMsg}');
        showCustomSnackBar(text: failure.errorMsg, isError: true);
        emit(state.copyWith(
          categoryStatus: CategoryStatus.error,
          errorMessage: failure.errorMsg,
        ));
      },
      (category) {
        Logger.logInfo(
            'CategoryBloc: Category stored successfully: ${category.title}');
        showCustomSnackBar(text: "Successfully stored category");
        final updatedCategories = List<CategoryModel>.from(state.categories)
          ..removeWhere((c) => c.id == category.id)
          ..add(category);

        emit(state.copyWith(
          categoryStatus: CategoryStatus.success,
          categories: updatedCategories,
          errorMessage: null,
        ));
      },
    );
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
            'CategoryBloc: Successfully fetched ${categoryResponse.data!.length} categories');

        // Separate parent and child categories
        final parentCategories = categoryResponse.data
            ?.where((category) => category.isParentCategory)
            .toList();

        final childCategories = categoryResponse.data
            ?.where((category) => !category.isParentCategory)
            .toList();

        emit(state.copyWith(
          categoryStatus: CategoryStatus.success,
          categories: categoryResponse.data!,
          parentCategories: parentCategories!,
          childCategories: childCategories!,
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

extension CategoryStateX on CategoryState {
  List<CategoryModel> get activeCategories =>
      categories.where((category) => category.isActive).toList();

  List<CategoryModel> get firstSixCategories => categories
      .where((category) => category.showInFirstSixCategories)
      .toList();

  List<CategoryModel> get approvedCategories =>
      categories.where((category) => category.isApproved).toList();

  List<CategoryModel> get activeParentCategories =>
      parentCategories.where((category) => category.isActive).toList();

  List<CategoryModel> get activeChildCategories =>
      childCategories.where((category) => category.isActive).toList();

  List<CategoryModel> getChildCategoriesForParent(int parentId) =>
      childCategories
          .where((category) => category.parentId == parentId)
          .toList();

  bool get hasCategoriesLoaded =>
      categoryStatus == CategoryStatus.success && categories.isNotEmpty;

  bool get isLoading => categoryStatus == CategoryStatus.loading;

  bool get hasError => categoryStatus == CategoryStatus.error;

  bool get isEmpty =>
      categoryStatus == CategoryStatus.success && categories.isEmpty;
}
