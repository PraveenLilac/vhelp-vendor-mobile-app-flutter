import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/logger.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_inner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_category_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/product_detail_model.dart';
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
    on<GetAddons>(_onGetAddons);
    on<SetSelectedAddonIds>(_onSetSelectedAddonIds);
    on<MarkOutOfStockProduct>(_onMarkOutOfStockProduct);
    on<ChangeStatusProduct>(_onChangeStatusProduct);
    on<GetAProduct>(_onGetAProduct);
    on<StoreProduct>(_onStoreProduct);
    on<SelectedCategory>(_onSelectedCategory);
  }

  void _onSelectedCategory(
    SelectedCategory event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(selectedCategoryId: event.id));
  }

  void _onSetSelectedAddonIds(
    SetSelectedAddonIds event,
    Emitter<CategoryState> emit,
  ) {
    emit(state.copyWith(selectedAddonIds: List<int>.from(event.ids)));
  }

  Future<void> _onGetAProduct(
    GetAProduct event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
      productDetailStatus: IsProductDetailStatus.loading,
      errorMessage: null,
    ));

    final result = await _categoryFacade.getAProduct(id: event.id);

    result.fold(
      (failure) {
        emit(state.copyWith(
          productDetailStatus: IsProductDetailStatus.error,
          errorMessage: failure.errorMsg,
        ));
        showCustomSnackBar(text: failure.errorMsg, isError: true);
      },
      (product) {
        emit(state.copyWith(
          selectedProduct: product,
          productDetailStatus: IsProductDetailStatus.success,
        ));
      },
    );
  }

  Future<void> _onStoreProduct(
    StoreProduct event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(categoryStatusInner: CategoryStatusInner.loading));
    final result = await _categoryFacade.storeProduct(body: event.body);
    result.fold(
      (failure) {
        showCustomSnackBar(
            text: failure.errorMsg ?? 'Something went wrong', isError: true);
        emit(state.copyWith(
          categoryStatusInner: CategoryStatusInner.error,
          errorMessage: failure.errorMsg,
        ));
      },
      (message) {
        showCustomSnackBar(text: message);
        emit(state.copyWith(
          categoryStatusInner: CategoryStatusInner.success,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onChangeStatusProduct(
    ChangeStatusProduct event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
        isChangeStatusProduct: IsChangeStatusProduct.loading,
        errorMessage: null));

    final failure = await _categoryFacade.changeStatusProduct(
      productHeadId: event.productHeadId,
    );

    failure.fold(
      (failure) {
        Logger.logError(
            'CategoryBloc: Failed to change product status - ${failure?.errorMsg}');
        showCustomSnackBar(
            text: failure?.errorMsg ?? "Something went wrong", isError: true);
        emit(state.copyWith(
          isChangeStatusProduct: IsChangeStatusProduct.error,
          errorMessage: failure?.errorMsg ?? "Something went wrong",
        ));
      },
      (message) {
        Logger.logInfo(
            'CategoryBloc: Product status changed successfully: $message');
        showCustomSnackBar(text: message);
        emit(state.copyWith(
          isChangeStatusProduct: IsChangeStatusProduct.success,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onMarkOutOfStockProduct(
    MarkOutOfStockProduct event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(
        isMarkingOutOfStock: IsMarkingOutOfStock.loading, errorMessage: null));

    final failure = await _categoryFacade.markOutOfStockProduct(
      productHeadId: event.productHeadId,
    );

    failure.fold(
      (failure) {
        Logger.logError(
            'CategoryBloc: Failed to mark product as out of stock - ${failure?.errorMsg}');
        showCustomSnackBar(
            text: failure?.errorMsg ?? "Something went wrong", isError: true);
        emit(state.copyWith(
          isMarkingOutOfStock: IsMarkingOutOfStock.error,
          errorMessage: failure?.errorMsg ?? "Something went wrong",
        ));
      },
      (message) {
        Logger.logInfo(
            'CategoryBloc: Product marked as out of stock successfully: $message');
        showCustomSnackBar(text: message);
        emit(state.copyWith(
          isMarkingOutOfStock: IsMarkingOutOfStock.success,
          errorMessage: null,
        ));
      },
    );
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

  Future<void> _onGetAddons(
    GetAddons event,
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
          addons: productResponse,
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
