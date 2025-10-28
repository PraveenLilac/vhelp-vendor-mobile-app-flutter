// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CategoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryEventCopyWith<$Res> {
  factory $CategoryEventCopyWith(
          CategoryEvent value, $Res Function(CategoryEvent) then) =
      _$CategoryEventCopyWithImpl<$Res, CategoryEvent>;
}

/// @nodoc
class _$CategoryEventCopyWithImpl<$Res, $Val extends CategoryEvent>
    implements $CategoryEventCopyWith<$Res> {
  _$CategoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
          _$StartedImpl value, $Res Function(_$StartedImpl) then) =
      __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
      _$StartedImpl _value, $Res Function(_$StartedImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'CategoryEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements CategoryEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$GetCategoriesByVendorImplCopyWith<$Res> {
  factory _$$GetCategoriesByVendorImplCopyWith(
          _$GetCategoriesByVendorImpl value,
          $Res Function(_$GetCategoriesByVendorImpl) then) =
      __$$GetCategoriesByVendorImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetCategoriesByVendorImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$GetCategoriesByVendorImpl>
    implements _$$GetCategoriesByVendorImplCopyWith<$Res> {
  __$$GetCategoriesByVendorImplCopyWithImpl(_$GetCategoriesByVendorImpl _value,
      $Res Function(_$GetCategoriesByVendorImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetCategoriesByVendorImpl implements GetCategoriesByVendor {
  const _$GetCategoriesByVendorImpl();

  @override
  String toString() {
    return 'CategoryEvent.getCategoriesByVendor()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetCategoriesByVendorImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return getCategoriesByVendor();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return getCategoriesByVendor?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getCategoriesByVendor != null) {
      return getCategoriesByVendor();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return getCategoriesByVendor(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return getCategoriesByVendor?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getCategoriesByVendor != null) {
      return getCategoriesByVendor(this);
    }
    return orElse();
  }
}

abstract class GetCategoriesByVendor implements CategoryEvent {
  const factory GetCategoriesByVendor() = _$GetCategoriesByVendorImpl;
}

/// @nodoc
abstract class _$$ClearCategoriesImplCopyWith<$Res> {
  factory _$$ClearCategoriesImplCopyWith(_$ClearCategoriesImpl value,
          $Res Function(_$ClearCategoriesImpl) then) =
      __$$ClearCategoriesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ClearCategoriesImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$ClearCategoriesImpl>
    implements _$$ClearCategoriesImplCopyWith<$Res> {
  __$$ClearCategoriesImplCopyWithImpl(
      _$ClearCategoriesImpl _value, $Res Function(_$ClearCategoriesImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ClearCategoriesImpl implements ClearCategories {
  const _$ClearCategoriesImpl();

  @override
  String toString() {
    return 'CategoryEvent.clearCategories()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ClearCategoriesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return clearCategories();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return clearCategories?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (clearCategories != null) {
      return clearCategories();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return clearCategories(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return clearCategories?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (clearCategories != null) {
      return clearCategories(this);
    }
    return orElse();
  }
}

abstract class ClearCategories implements CategoryEvent {
  const factory ClearCategories() = _$ClearCategoriesImpl;
}

/// @nodoc
abstract class _$$StoreCategoryImplCopyWith<$Res> {
  factory _$$StoreCategoryImplCopyWith(
          _$StoreCategoryImpl value, $Res Function(_$StoreCategoryImpl) then) =
      __$$StoreCategoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? id, String title});
}

/// @nodoc
class __$$StoreCategoryImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$StoreCategoryImpl>
    implements _$$StoreCategoryImplCopyWith<$Res> {
  __$$StoreCategoryImplCopyWithImpl(
      _$StoreCategoryImpl _value, $Res Function(_$StoreCategoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = null,
  }) {
    return _then(_$StoreCategoryImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$StoreCategoryImpl implements StoreCategory {
  const _$StoreCategoryImpl({this.id, required this.title});

  @override
  final int? id;
  @override
  final String title;

  @override
  String toString() {
    return 'CategoryEvent.storeCategory(id: $id, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, title);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreCategoryImplCopyWith<_$StoreCategoryImpl> get copyWith =>
      __$$StoreCategoryImplCopyWithImpl<_$StoreCategoryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return storeCategory(id, title);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return storeCategory?.call(id, title);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (storeCategory != null) {
      return storeCategory(id, title);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return storeCategory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return storeCategory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (storeCategory != null) {
      return storeCategory(this);
    }
    return orElse();
  }
}

abstract class StoreCategory implements CategoryEvent {
  const factory StoreCategory({final int? id, required final String title}) =
      _$StoreCategoryImpl;

  int? get id;
  String get title;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreCategoryImplCopyWith<_$StoreCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetProductsImplCopyWith<$Res> {
  factory _$$GetProductsImplCopyWith(
          _$GetProductsImpl value, $Res Function(_$GetProductsImpl) then) =
      __$$GetProductsImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int? categoryId,
      bool? isRecommended,
      bool? isSpecialOffer,
      bool? isMostBooked,
      bool? isAddon,
      int? addonProductHeadId});
}

/// @nodoc
class __$$GetProductsImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$GetProductsImpl>
    implements _$$GetProductsImplCopyWith<$Res> {
  __$$GetProductsImplCopyWithImpl(
      _$GetProductsImpl _value, $Res Function(_$GetProductsImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? isRecommended = freezed,
    Object? isSpecialOffer = freezed,
    Object? isMostBooked = freezed,
    Object? isAddon = freezed,
    Object? addonProductHeadId = freezed,
  }) {
    return _then(_$GetProductsImpl(
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      isRecommended: freezed == isRecommended
          ? _value.isRecommended
          : isRecommended // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSpecialOffer: freezed == isSpecialOffer
          ? _value.isSpecialOffer
          : isSpecialOffer // ignore: cast_nullable_to_non_nullable
              as bool?,
      isMostBooked: freezed == isMostBooked
          ? _value.isMostBooked
          : isMostBooked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isAddon: freezed == isAddon
          ? _value.isAddon
          : isAddon // ignore: cast_nullable_to_non_nullable
              as bool?,
      addonProductHeadId: freezed == addonProductHeadId
          ? _value.addonProductHeadId
          : addonProductHeadId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$GetProductsImpl implements GetProducts {
  const _$GetProductsImpl(
      {this.categoryId,
      this.isRecommended,
      this.isSpecialOffer,
      this.isMostBooked,
      this.isAddon,
      this.addonProductHeadId});

  @override
  final int? categoryId;
  @override
  final bool? isRecommended;
  @override
  final bool? isSpecialOffer;
  @override
  final bool? isMostBooked;
  @override
  final bool? isAddon;
  @override
  final int? addonProductHeadId;

  @override
  String toString() {
    return 'CategoryEvent.getProducts(categoryId: $categoryId, isRecommended: $isRecommended, isSpecialOffer: $isSpecialOffer, isMostBooked: $isMostBooked, isAddon: $isAddon, addonProductHeadId: $addonProductHeadId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetProductsImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.isRecommended, isRecommended) ||
                other.isRecommended == isRecommended) &&
            (identical(other.isSpecialOffer, isSpecialOffer) ||
                other.isSpecialOffer == isSpecialOffer) &&
            (identical(other.isMostBooked, isMostBooked) ||
                other.isMostBooked == isMostBooked) &&
            (identical(other.isAddon, isAddon) || other.isAddon == isAddon) &&
            (identical(other.addonProductHeadId, addonProductHeadId) ||
                other.addonProductHeadId == addonProductHeadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, categoryId, isRecommended,
      isSpecialOffer, isMostBooked, isAddon, addonProductHeadId);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetProductsImplCopyWith<_$GetProductsImpl> get copyWith =>
      __$$GetProductsImplCopyWithImpl<_$GetProductsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return getProducts(categoryId, isRecommended, isSpecialOffer, isMostBooked,
        isAddon, addonProductHeadId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return getProducts?.call(categoryId, isRecommended, isSpecialOffer,
        isMostBooked, isAddon, addonProductHeadId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getProducts != null) {
      return getProducts(categoryId, isRecommended, isSpecialOffer,
          isMostBooked, isAddon, addonProductHeadId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return getProducts(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return getProducts?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getProducts != null) {
      return getProducts(this);
    }
    return orElse();
  }
}

abstract class GetProducts implements CategoryEvent {
  const factory GetProducts(
      {final int? categoryId,
      final bool? isRecommended,
      final bool? isSpecialOffer,
      final bool? isMostBooked,
      final bool? isAddon,
      final int? addonProductHeadId}) = _$GetProductsImpl;

  int? get categoryId;
  bool? get isRecommended;
  bool? get isSpecialOffer;
  bool? get isMostBooked;
  bool? get isAddon;
  int? get addonProductHeadId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetProductsImplCopyWith<_$GetProductsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetAddonsImplCopyWith<$Res> {
  factory _$$GetAddonsImplCopyWith(
          _$GetAddonsImpl value, $Res Function(_$GetAddonsImpl) then) =
      __$$GetAddonsImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {int? categoryId,
      bool? isRecommended,
      bool? isSpecialOffer,
      bool? isMostBooked,
      bool? isAddon,
      int? addonProductHeadId});
}

/// @nodoc
class __$$GetAddonsImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$GetAddonsImpl>
    implements _$$GetAddonsImplCopyWith<$Res> {
  __$$GetAddonsImplCopyWithImpl(
      _$GetAddonsImpl _value, $Res Function(_$GetAddonsImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = freezed,
    Object? isRecommended = freezed,
    Object? isSpecialOffer = freezed,
    Object? isMostBooked = freezed,
    Object? isAddon = freezed,
    Object? addonProductHeadId = freezed,
  }) {
    return _then(_$GetAddonsImpl(
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      isRecommended: freezed == isRecommended
          ? _value.isRecommended
          : isRecommended // ignore: cast_nullable_to_non_nullable
              as bool?,
      isSpecialOffer: freezed == isSpecialOffer
          ? _value.isSpecialOffer
          : isSpecialOffer // ignore: cast_nullable_to_non_nullable
              as bool?,
      isMostBooked: freezed == isMostBooked
          ? _value.isMostBooked
          : isMostBooked // ignore: cast_nullable_to_non_nullable
              as bool?,
      isAddon: freezed == isAddon
          ? _value.isAddon
          : isAddon // ignore: cast_nullable_to_non_nullable
              as bool?,
      addonProductHeadId: freezed == addonProductHeadId
          ? _value.addonProductHeadId
          : addonProductHeadId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$GetAddonsImpl implements GetAddons {
  const _$GetAddonsImpl(
      {this.categoryId,
      this.isRecommended,
      this.isSpecialOffer,
      this.isMostBooked,
      this.isAddon,
      this.addonProductHeadId});

  @override
  final int? categoryId;
  @override
  final bool? isRecommended;
  @override
  final bool? isSpecialOffer;
  @override
  final bool? isMostBooked;
  @override
  final bool? isAddon;
  @override
  final int? addonProductHeadId;

  @override
  String toString() {
    return 'CategoryEvent.getAddons(categoryId: $categoryId, isRecommended: $isRecommended, isSpecialOffer: $isSpecialOffer, isMostBooked: $isMostBooked, isAddon: $isAddon, addonProductHeadId: $addonProductHeadId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetAddonsImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.isRecommended, isRecommended) ||
                other.isRecommended == isRecommended) &&
            (identical(other.isSpecialOffer, isSpecialOffer) ||
                other.isSpecialOffer == isSpecialOffer) &&
            (identical(other.isMostBooked, isMostBooked) ||
                other.isMostBooked == isMostBooked) &&
            (identical(other.isAddon, isAddon) || other.isAddon == isAddon) &&
            (identical(other.addonProductHeadId, addonProductHeadId) ||
                other.addonProductHeadId == addonProductHeadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, categoryId, isRecommended,
      isSpecialOffer, isMostBooked, isAddon, addonProductHeadId);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetAddonsImplCopyWith<_$GetAddonsImpl> get copyWith =>
      __$$GetAddonsImplCopyWithImpl<_$GetAddonsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return getAddons(categoryId, isRecommended, isSpecialOffer, isMostBooked,
        isAddon, addonProductHeadId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return getAddons?.call(categoryId, isRecommended, isSpecialOffer,
        isMostBooked, isAddon, addonProductHeadId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getAddons != null) {
      return getAddons(categoryId, isRecommended, isSpecialOffer, isMostBooked,
          isAddon, addonProductHeadId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return getAddons(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return getAddons?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getAddons != null) {
      return getAddons(this);
    }
    return orElse();
  }
}

abstract class GetAddons implements CategoryEvent {
  const factory GetAddons(
      {final int? categoryId,
      final bool? isRecommended,
      final bool? isSpecialOffer,
      final bool? isMostBooked,
      final bool? isAddon,
      final int? addonProductHeadId}) = _$GetAddonsImpl;

  int? get categoryId;
  bool? get isRecommended;
  bool? get isSpecialOffer;
  bool? get isMostBooked;
  bool? get isAddon;
  int? get addonProductHeadId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetAddonsImplCopyWith<_$GetAddonsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetSelectedAddonIdsImplCopyWith<$Res> {
  factory _$$SetSelectedAddonIdsImplCopyWith(_$SetSelectedAddonIdsImpl value,
          $Res Function(_$SetSelectedAddonIdsImpl) then) =
      __$$SetSelectedAddonIdsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<int> ids});
}

/// @nodoc
class __$$SetSelectedAddonIdsImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$SetSelectedAddonIdsImpl>
    implements _$$SetSelectedAddonIdsImplCopyWith<$Res> {
  __$$SetSelectedAddonIdsImplCopyWithImpl(_$SetSelectedAddonIdsImpl _value,
      $Res Function(_$SetSelectedAddonIdsImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ids = null,
  }) {
    return _then(_$SetSelectedAddonIdsImpl(
      ids: null == ids
          ? _value._ids
          : ids // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$SetSelectedAddonIdsImpl implements SetSelectedAddonIds {
  const _$SetSelectedAddonIdsImpl({required final List<int> ids}) : _ids = ids;

  final List<int> _ids;
  @override
  List<int> get ids {
    if (_ids is EqualUnmodifiableListView) return _ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ids);
  }

  @override
  String toString() {
    return 'CategoryEvent.setSelectedAddonIds(ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetSelectedAddonIdsImpl &&
            const DeepCollectionEquality().equals(other._ids, _ids));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ids));

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SetSelectedAddonIdsImplCopyWith<_$SetSelectedAddonIdsImpl> get copyWith =>
      __$$SetSelectedAddonIdsImplCopyWithImpl<_$SetSelectedAddonIdsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return setSelectedAddonIds(ids);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return setSelectedAddonIds?.call(ids);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (setSelectedAddonIds != null) {
      return setSelectedAddonIds(ids);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return setSelectedAddonIds(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return setSelectedAddonIds?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (setSelectedAddonIds != null) {
      return setSelectedAddonIds(this);
    }
    return orElse();
  }
}

abstract class SetSelectedAddonIds implements CategoryEvent {
  const factory SetSelectedAddonIds({required final List<int> ids}) =
      _$SetSelectedAddonIdsImpl;

  List<int> get ids;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SetSelectedAddonIdsImplCopyWith<_$SetSelectedAddonIdsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$MarkOutOfStockProductImplCopyWith<$Res> {
  factory _$$MarkOutOfStockProductImplCopyWith(
          _$MarkOutOfStockProductImpl value,
          $Res Function(_$MarkOutOfStockProductImpl) then) =
      __$$MarkOutOfStockProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int productHeadId});
}

/// @nodoc
class __$$MarkOutOfStockProductImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$MarkOutOfStockProductImpl>
    implements _$$MarkOutOfStockProductImplCopyWith<$Res> {
  __$$MarkOutOfStockProductImplCopyWithImpl(_$MarkOutOfStockProductImpl _value,
      $Res Function(_$MarkOutOfStockProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productHeadId = null,
  }) {
    return _then(_$MarkOutOfStockProductImpl(
      productHeadId: null == productHeadId
          ? _value.productHeadId
          : productHeadId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$MarkOutOfStockProductImpl implements MarkOutOfStockProduct {
  const _$MarkOutOfStockProductImpl({required this.productHeadId});

  @override
  final int productHeadId;

  @override
  String toString() {
    return 'CategoryEvent.markOutOfStockProduct(productHeadId: $productHeadId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MarkOutOfStockProductImpl &&
            (identical(other.productHeadId, productHeadId) ||
                other.productHeadId == productHeadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productHeadId);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MarkOutOfStockProductImplCopyWith<_$MarkOutOfStockProductImpl>
      get copyWith => __$$MarkOutOfStockProductImplCopyWithImpl<
          _$MarkOutOfStockProductImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return markOutOfStockProduct(productHeadId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return markOutOfStockProduct?.call(productHeadId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (markOutOfStockProduct != null) {
      return markOutOfStockProduct(productHeadId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return markOutOfStockProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return markOutOfStockProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (markOutOfStockProduct != null) {
      return markOutOfStockProduct(this);
    }
    return orElse();
  }
}

abstract class MarkOutOfStockProduct implements CategoryEvent {
  const factory MarkOutOfStockProduct({required final int productHeadId}) =
      _$MarkOutOfStockProductImpl;

  int get productHeadId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MarkOutOfStockProductImplCopyWith<_$MarkOutOfStockProductImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChangeStatusProductImplCopyWith<$Res> {
  factory _$$ChangeStatusProductImplCopyWith(_$ChangeStatusProductImpl value,
          $Res Function(_$ChangeStatusProductImpl) then) =
      __$$ChangeStatusProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int productHeadId});
}

/// @nodoc
class __$$ChangeStatusProductImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$ChangeStatusProductImpl>
    implements _$$ChangeStatusProductImplCopyWith<$Res> {
  __$$ChangeStatusProductImplCopyWithImpl(_$ChangeStatusProductImpl _value,
      $Res Function(_$ChangeStatusProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productHeadId = null,
  }) {
    return _then(_$ChangeStatusProductImpl(
      productHeadId: null == productHeadId
          ? _value.productHeadId
          : productHeadId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ChangeStatusProductImpl implements ChangeStatusProduct {
  const _$ChangeStatusProductImpl({required this.productHeadId});

  @override
  final int productHeadId;

  @override
  String toString() {
    return 'CategoryEvent.changeStatusProduct(productHeadId: $productHeadId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChangeStatusProductImpl &&
            (identical(other.productHeadId, productHeadId) ||
                other.productHeadId == productHeadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productHeadId);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChangeStatusProductImplCopyWith<_$ChangeStatusProductImpl> get copyWith =>
      __$$ChangeStatusProductImplCopyWithImpl<_$ChangeStatusProductImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return changeStatusProduct(productHeadId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return changeStatusProduct?.call(productHeadId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (changeStatusProduct != null) {
      return changeStatusProduct(productHeadId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return changeStatusProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return changeStatusProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (changeStatusProduct != null) {
      return changeStatusProduct(this);
    }
    return orElse();
  }
}

abstract class ChangeStatusProduct implements CategoryEvent {
  const factory ChangeStatusProduct({required final int productHeadId}) =
      _$ChangeStatusProductImpl;

  int get productHeadId;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChangeStatusProductImplCopyWith<_$ChangeStatusProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetAProductImplCopyWith<$Res> {
  factory _$$GetAProductImplCopyWith(
          _$GetAProductImpl value, $Res Function(_$GetAProductImpl) then) =
      __$$GetAProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$GetAProductImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$GetAProductImpl>
    implements _$$GetAProductImplCopyWith<$Res> {
  __$$GetAProductImplCopyWithImpl(
      _$GetAProductImpl _value, $Res Function(_$GetAProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$GetAProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$GetAProductImpl implements GetAProduct {
  const _$GetAProductImpl({required this.id});

  @override
  final int id;

  @override
  String toString() {
    return 'CategoryEvent.getAProduct(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetAProductImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetAProductImplCopyWith<_$GetAProductImpl> get copyWith =>
      __$$GetAProductImplCopyWithImpl<_$GetAProductImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return getAProduct(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return getAProduct?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getAProduct != null) {
      return getAProduct(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return getAProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return getAProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (getAProduct != null) {
      return getAProduct(this);
    }
    return orElse();
  }
}

abstract class GetAProduct implements CategoryEvent {
  const factory GetAProduct({required final int id}) = _$GetAProductImpl;

  int get id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetAProductImplCopyWith<_$GetAProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$StoreProductImplCopyWith<$Res> {
  factory _$$StoreProductImplCopyWith(
          _$StoreProductImpl value, $Res Function(_$StoreProductImpl) then) =
      __$$StoreProductImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, dynamic> body});
}

/// @nodoc
class __$$StoreProductImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$StoreProductImpl>
    implements _$$StoreProductImplCopyWith<$Res> {
  __$$StoreProductImplCopyWithImpl(
      _$StoreProductImpl _value, $Res Function(_$StoreProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? body = null,
  }) {
    return _then(_$StoreProductImpl(
      body: null == body
          ? _value._body
          : body // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc

class _$StoreProductImpl implements StoreProduct {
  const _$StoreProductImpl({required final Map<String, dynamic> body})
      : _body = body;

  final Map<String, dynamic> _body;
  @override
  Map<String, dynamic> get body {
    if (_body is EqualUnmodifiableMapView) return _body;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_body);
  }

  @override
  String toString() {
    return 'CategoryEvent.storeProduct(body: $body)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreProductImpl &&
            const DeepCollectionEquality().equals(other._body, _body));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_body));

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreProductImplCopyWith<_$StoreProductImpl> get copyWith =>
      __$$StoreProductImplCopyWithImpl<_$StoreProductImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return storeProduct(body);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return storeProduct?.call(body);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (storeProduct != null) {
      return storeProduct(body);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return storeProduct(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return storeProduct?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (storeProduct != null) {
      return storeProduct(this);
    }
    return orElse();
  }
}

abstract class StoreProduct implements CategoryEvent {
  const factory StoreProduct({required final Map<String, dynamic> body}) =
      _$StoreProductImpl;

  Map<String, dynamic> get body;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreProductImplCopyWith<_$StoreProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectedCategoryImplCopyWith<$Res> {
  factory _$$SelectedCategoryImplCopyWith(_$SelectedCategoryImpl value,
          $Res Function(_$SelectedCategoryImpl) then) =
      __$$SelectedCategoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$$SelectedCategoryImplCopyWithImpl<$Res>
    extends _$CategoryEventCopyWithImpl<$Res, _$SelectedCategoryImpl>
    implements _$$SelectedCategoryImplCopyWith<$Res> {
  __$$SelectedCategoryImplCopyWithImpl(_$SelectedCategoryImpl _value,
      $Res Function(_$SelectedCategoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$SelectedCategoryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$SelectedCategoryImpl implements SelectedCategory {
  const _$SelectedCategoryImpl({required this.id});

  @override
  final int id;

  @override
  String toString() {
    return 'CategoryEvent.selectedCategory(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectedCategoryImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectedCategoryImplCopyWith<_$SelectedCategoryImpl> get copyWith =>
      __$$SelectedCategoryImplCopyWithImpl<_$SelectedCategoryImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() getCategoriesByVendor,
    required TResult Function() clearCategories,
    required TResult Function(int? id, String title) storeCategory,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getProducts,
    required TResult Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)
        getAddons,
    required TResult Function(List<int> ids) setSelectedAddonIds,
    required TResult Function(int productHeadId) markOutOfStockProduct,
    required TResult Function(int productHeadId) changeStatusProduct,
    required TResult Function(int id) getAProduct,
    required TResult Function(Map<String, dynamic> body) storeProduct,
    required TResult Function(int id) selectedCategory,
  }) {
    return selectedCategory(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? getCategoriesByVendor,
    TResult? Function()? clearCategories,
    TResult? Function(int? id, String title)? storeCategory,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getProducts,
    TResult? Function(
            int? categoryId,
            bool? isRecommended,
            bool? isSpecialOffer,
            bool? isMostBooked,
            bool? isAddon,
            int? addonProductHeadId)?
        getAddons,
    TResult? Function(List<int> ids)? setSelectedAddonIds,
    TResult? Function(int productHeadId)? markOutOfStockProduct,
    TResult? Function(int productHeadId)? changeStatusProduct,
    TResult? Function(int id)? getAProduct,
    TResult? Function(Map<String, dynamic> body)? storeProduct,
    TResult? Function(int id)? selectedCategory,
  }) {
    return selectedCategory?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? getCategoriesByVendor,
    TResult Function()? clearCategories,
    TResult Function(int? id, String title)? storeCategory,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getProducts,
    TResult Function(int? categoryId, bool? isRecommended, bool? isSpecialOffer,
            bool? isMostBooked, bool? isAddon, int? addonProductHeadId)?
        getAddons,
    TResult Function(List<int> ids)? setSelectedAddonIds,
    TResult Function(int productHeadId)? markOutOfStockProduct,
    TResult Function(int productHeadId)? changeStatusProduct,
    TResult Function(int id)? getAProduct,
    TResult Function(Map<String, dynamic> body)? storeProduct,
    TResult Function(int id)? selectedCategory,
    required TResult orElse(),
  }) {
    if (selectedCategory != null) {
      return selectedCategory(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(GetCategoriesByVendor value)
        getCategoriesByVendor,
    required TResult Function(ClearCategories value) clearCategories,
    required TResult Function(StoreCategory value) storeCategory,
    required TResult Function(GetProducts value) getProducts,
    required TResult Function(GetAddons value) getAddons,
    required TResult Function(SetSelectedAddonIds value) setSelectedAddonIds,
    required TResult Function(MarkOutOfStockProduct value)
        markOutOfStockProduct,
    required TResult Function(ChangeStatusProduct value) changeStatusProduct,
    required TResult Function(GetAProduct value) getAProduct,
    required TResult Function(StoreProduct value) storeProduct,
    required TResult Function(SelectedCategory value) selectedCategory,
  }) {
    return selectedCategory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult? Function(ClearCategories value)? clearCategories,
    TResult? Function(StoreCategory value)? storeCategory,
    TResult? Function(GetProducts value)? getProducts,
    TResult? Function(GetAddons value)? getAddons,
    TResult? Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult? Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult? Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult? Function(GetAProduct value)? getAProduct,
    TResult? Function(StoreProduct value)? storeProduct,
    TResult? Function(SelectedCategory value)? selectedCategory,
  }) {
    return selectedCategory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(GetCategoriesByVendor value)? getCategoriesByVendor,
    TResult Function(ClearCategories value)? clearCategories,
    TResult Function(StoreCategory value)? storeCategory,
    TResult Function(GetProducts value)? getProducts,
    TResult Function(GetAddons value)? getAddons,
    TResult Function(SetSelectedAddonIds value)? setSelectedAddonIds,
    TResult Function(MarkOutOfStockProduct value)? markOutOfStockProduct,
    TResult Function(ChangeStatusProduct value)? changeStatusProduct,
    TResult Function(GetAProduct value)? getAProduct,
    TResult Function(StoreProduct value)? storeProduct,
    TResult Function(SelectedCategory value)? selectedCategory,
    required TResult orElse(),
  }) {
    if (selectedCategory != null) {
      return selectedCategory(this);
    }
    return orElse();
  }
}

abstract class SelectedCategory implements CategoryEvent {
  const factory SelectedCategory({required final int id}) =
      _$SelectedCategoryImpl;

  int get id;

  /// Create a copy of CategoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectedCategoryImplCopyWith<_$SelectedCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CategoryState {
  CategoryStatus get categoryStatus => throw _privateConstructorUsedError;
  CategoryStatusInner get categoryStatusInner =>
      throw _privateConstructorUsedError;
  List<CategoryModel> get categories => throw _privateConstructorUsedError;
  List<CategoryModel> get parentCategories =>
      throw _privateConstructorUsedError;
  List<CategoryModel> get childCategories => throw _privateConstructorUsedError;
  List<ProductResponseModel> get products => throw _privateConstructorUsedError;
  List<ProductResponseModel> get addons => throw _privateConstructorUsedError;
  List<int> get selectedAddonIds => throw _privateConstructorUsedError;
  IsMarkingOutOfStock get isMarkingOutOfStock =>
      throw _privateConstructorUsedError;
  IsChangeStatusProduct get isChangeStatusProduct =>
      throw _privateConstructorUsedError;
  int? get selectedCategoryId => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get currentServiceCode => throw _privateConstructorUsedError;
  ProductDetailResponseModel? get selectedProduct =>
      throw _privateConstructorUsedError;
  IsProductDetailStatus get productDetailStatus =>
      throw _privateConstructorUsedError;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryStateCopyWith<CategoryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryStateCopyWith<$Res> {
  factory $CategoryStateCopyWith(
          CategoryState value, $Res Function(CategoryState) then) =
      _$CategoryStateCopyWithImpl<$Res, CategoryState>;
  @useResult
  $Res call(
      {CategoryStatus categoryStatus,
      CategoryStatusInner categoryStatusInner,
      List<CategoryModel> categories,
      List<CategoryModel> parentCategories,
      List<CategoryModel> childCategories,
      List<ProductResponseModel> products,
      List<ProductResponseModel> addons,
      List<int> selectedAddonIds,
      IsMarkingOutOfStock isMarkingOutOfStock,
      IsChangeStatusProduct isChangeStatusProduct,
      int? selectedCategoryId,
      String? errorMessage,
      String? currentServiceCode,
      ProductDetailResponseModel? selectedProduct,
      IsProductDetailStatus productDetailStatus});
}

/// @nodoc
class _$CategoryStateCopyWithImpl<$Res, $Val extends CategoryState>
    implements $CategoryStateCopyWith<$Res> {
  _$CategoryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryStatus = null,
    Object? categoryStatusInner = null,
    Object? categories = null,
    Object? parentCategories = null,
    Object? childCategories = null,
    Object? products = null,
    Object? addons = null,
    Object? selectedAddonIds = null,
    Object? isMarkingOutOfStock = null,
    Object? isChangeStatusProduct = null,
    Object? selectedCategoryId = freezed,
    Object? errorMessage = freezed,
    Object? currentServiceCode = freezed,
    Object? selectedProduct = freezed,
    Object? productDetailStatus = null,
  }) {
    return _then(_value.copyWith(
      categoryStatus: null == categoryStatus
          ? _value.categoryStatus
          : categoryStatus // ignore: cast_nullable_to_non_nullable
              as CategoryStatus,
      categoryStatusInner: null == categoryStatusInner
          ? _value.categoryStatusInner
          : categoryStatusInner // ignore: cast_nullable_to_non_nullable
              as CategoryStatusInner,
      categories: null == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      parentCategories: null == parentCategories
          ? _value.parentCategories
          : parentCategories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      childCategories: null == childCategories
          ? _value.childCategories
          : childCategories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      products: null == products
          ? _value.products
          : products // ignore: cast_nullable_to_non_nullable
              as List<ProductResponseModel>,
      addons: null == addons
          ? _value.addons
          : addons // ignore: cast_nullable_to_non_nullable
              as List<ProductResponseModel>,
      selectedAddonIds: null == selectedAddonIds
          ? _value.selectedAddonIds
          : selectedAddonIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      isMarkingOutOfStock: null == isMarkingOutOfStock
          ? _value.isMarkingOutOfStock
          : isMarkingOutOfStock // ignore: cast_nullable_to_non_nullable
              as IsMarkingOutOfStock,
      isChangeStatusProduct: null == isChangeStatusProduct
          ? _value.isChangeStatusProduct
          : isChangeStatusProduct // ignore: cast_nullable_to_non_nullable
              as IsChangeStatusProduct,
      selectedCategoryId: freezed == selectedCategoryId
          ? _value.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      currentServiceCode: freezed == currentServiceCode
          ? _value.currentServiceCode
          : currentServiceCode // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedProduct: freezed == selectedProduct
          ? _value.selectedProduct
          : selectedProduct // ignore: cast_nullable_to_non_nullable
              as ProductDetailResponseModel?,
      productDetailStatus: null == productDetailStatus
          ? _value.productDetailStatus
          : productDetailStatus // ignore: cast_nullable_to_non_nullable
              as IsProductDetailStatus,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryStateImplCopyWith<$Res>
    implements $CategoryStateCopyWith<$Res> {
  factory _$$CategoryStateImplCopyWith(
          _$CategoryStateImpl value, $Res Function(_$CategoryStateImpl) then) =
      __$$CategoryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {CategoryStatus categoryStatus,
      CategoryStatusInner categoryStatusInner,
      List<CategoryModel> categories,
      List<CategoryModel> parentCategories,
      List<CategoryModel> childCategories,
      List<ProductResponseModel> products,
      List<ProductResponseModel> addons,
      List<int> selectedAddonIds,
      IsMarkingOutOfStock isMarkingOutOfStock,
      IsChangeStatusProduct isChangeStatusProduct,
      int? selectedCategoryId,
      String? errorMessage,
      String? currentServiceCode,
      ProductDetailResponseModel? selectedProduct,
      IsProductDetailStatus productDetailStatus});
}

/// @nodoc
class __$$CategoryStateImplCopyWithImpl<$Res>
    extends _$CategoryStateCopyWithImpl<$Res, _$CategoryStateImpl>
    implements _$$CategoryStateImplCopyWith<$Res> {
  __$$CategoryStateImplCopyWithImpl(
      _$CategoryStateImpl _value, $Res Function(_$CategoryStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryStatus = null,
    Object? categoryStatusInner = null,
    Object? categories = null,
    Object? parentCategories = null,
    Object? childCategories = null,
    Object? products = null,
    Object? addons = null,
    Object? selectedAddonIds = null,
    Object? isMarkingOutOfStock = null,
    Object? isChangeStatusProduct = null,
    Object? selectedCategoryId = freezed,
    Object? errorMessage = freezed,
    Object? currentServiceCode = freezed,
    Object? selectedProduct = freezed,
    Object? productDetailStatus = null,
  }) {
    return _then(_$CategoryStateImpl(
      categoryStatus: null == categoryStatus
          ? _value.categoryStatus
          : categoryStatus // ignore: cast_nullable_to_non_nullable
              as CategoryStatus,
      categoryStatusInner: null == categoryStatusInner
          ? _value.categoryStatusInner
          : categoryStatusInner // ignore: cast_nullable_to_non_nullable
              as CategoryStatusInner,
      categories: null == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      parentCategories: null == parentCategories
          ? _value._parentCategories
          : parentCategories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      childCategories: null == childCategories
          ? _value._childCategories
          : childCategories // ignore: cast_nullable_to_non_nullable
              as List<CategoryModel>,
      products: null == products
          ? _value._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<ProductResponseModel>,
      addons: null == addons
          ? _value._addons
          : addons // ignore: cast_nullable_to_non_nullable
              as List<ProductResponseModel>,
      selectedAddonIds: null == selectedAddonIds
          ? _value._selectedAddonIds
          : selectedAddonIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
      isMarkingOutOfStock: null == isMarkingOutOfStock
          ? _value.isMarkingOutOfStock
          : isMarkingOutOfStock // ignore: cast_nullable_to_non_nullable
              as IsMarkingOutOfStock,
      isChangeStatusProduct: null == isChangeStatusProduct
          ? _value.isChangeStatusProduct
          : isChangeStatusProduct // ignore: cast_nullable_to_non_nullable
              as IsChangeStatusProduct,
      selectedCategoryId: freezed == selectedCategoryId
          ? _value.selectedCategoryId
          : selectedCategoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      currentServiceCode: freezed == currentServiceCode
          ? _value.currentServiceCode
          : currentServiceCode // ignore: cast_nullable_to_non_nullable
              as String?,
      selectedProduct: freezed == selectedProduct
          ? _value.selectedProduct
          : selectedProduct // ignore: cast_nullable_to_non_nullable
              as ProductDetailResponseModel?,
      productDetailStatus: null == productDetailStatus
          ? _value.productDetailStatus
          : productDetailStatus // ignore: cast_nullable_to_non_nullable
              as IsProductDetailStatus,
    ));
  }
}

/// @nodoc

class _$CategoryStateImpl implements _CategoryState {
  const _$CategoryStateImpl(
      {required this.categoryStatus,
      required this.categoryStatusInner,
      required final List<CategoryModel> categories,
      required final List<CategoryModel> parentCategories,
      required final List<CategoryModel> childCategories,
      required final List<ProductResponseModel> products,
      required final List<ProductResponseModel> addons,
      required final List<int> selectedAddonIds,
      required this.isMarkingOutOfStock,
      required this.isChangeStatusProduct,
      required this.selectedCategoryId,
      this.errorMessage,
      this.currentServiceCode,
      this.selectedProduct,
      required this.productDetailStatus})
      : _categories = categories,
        _parentCategories = parentCategories,
        _childCategories = childCategories,
        _products = products,
        _addons = addons,
        _selectedAddonIds = selectedAddonIds;

  @override
  final CategoryStatus categoryStatus;
  @override
  final CategoryStatusInner categoryStatusInner;
  final List<CategoryModel> _categories;
  @override
  List<CategoryModel> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_categories);
  }

  final List<CategoryModel> _parentCategories;
  @override
  List<CategoryModel> get parentCategories {
    if (_parentCategories is EqualUnmodifiableListView)
      return _parentCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_parentCategories);
  }

  final List<CategoryModel> _childCategories;
  @override
  List<CategoryModel> get childCategories {
    if (_childCategories is EqualUnmodifiableListView) return _childCategories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_childCategories);
  }

  final List<ProductResponseModel> _products;
  @override
  List<ProductResponseModel> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  final List<ProductResponseModel> _addons;
  @override
  List<ProductResponseModel> get addons {
    if (_addons is EqualUnmodifiableListView) return _addons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_addons);
  }

  final List<int> _selectedAddonIds;
  @override
  List<int> get selectedAddonIds {
    if (_selectedAddonIds is EqualUnmodifiableListView)
      return _selectedAddonIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedAddonIds);
  }

  @override
  final IsMarkingOutOfStock isMarkingOutOfStock;
  @override
  final IsChangeStatusProduct isChangeStatusProduct;
  @override
  final int? selectedCategoryId;
  @override
  final String? errorMessage;
  @override
  final String? currentServiceCode;
  @override
  final ProductDetailResponseModel? selectedProduct;
  @override
  final IsProductDetailStatus productDetailStatus;

  @override
  String toString() {
    return 'CategoryState(categoryStatus: $categoryStatus, categoryStatusInner: $categoryStatusInner, categories: $categories, parentCategories: $parentCategories, childCategories: $childCategories, products: $products, addons: $addons, selectedAddonIds: $selectedAddonIds, isMarkingOutOfStock: $isMarkingOutOfStock, isChangeStatusProduct: $isChangeStatusProduct, selectedCategoryId: $selectedCategoryId, errorMessage: $errorMessage, currentServiceCode: $currentServiceCode, selectedProduct: $selectedProduct, productDetailStatus: $productDetailStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryStateImpl &&
            (identical(other.categoryStatus, categoryStatus) ||
                other.categoryStatus == categoryStatus) &&
            (identical(other.categoryStatusInner, categoryStatusInner) ||
                other.categoryStatusInner == categoryStatusInner) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories) &&
            const DeepCollectionEquality()
                .equals(other._parentCategories, _parentCategories) &&
            const DeepCollectionEquality()
                .equals(other._childCategories, _childCategories) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            const DeepCollectionEquality().equals(other._addons, _addons) &&
            const DeepCollectionEquality()
                .equals(other._selectedAddonIds, _selectedAddonIds) &&
            (identical(other.isMarkingOutOfStock, isMarkingOutOfStock) ||
                other.isMarkingOutOfStock == isMarkingOutOfStock) &&
            (identical(other.isChangeStatusProduct, isChangeStatusProduct) ||
                other.isChangeStatusProduct == isChangeStatusProduct) &&
            (identical(other.selectedCategoryId, selectedCategoryId) ||
                other.selectedCategoryId == selectedCategoryId) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.currentServiceCode, currentServiceCode) ||
                other.currentServiceCode == currentServiceCode) &&
            (identical(other.selectedProduct, selectedProduct) ||
                other.selectedProduct == selectedProduct) &&
            (identical(other.productDetailStatus, productDetailStatus) ||
                other.productDetailStatus == productDetailStatus));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      categoryStatus,
      categoryStatusInner,
      const DeepCollectionEquality().hash(_categories),
      const DeepCollectionEquality().hash(_parentCategories),
      const DeepCollectionEquality().hash(_childCategories),
      const DeepCollectionEquality().hash(_products),
      const DeepCollectionEquality().hash(_addons),
      const DeepCollectionEquality().hash(_selectedAddonIds),
      isMarkingOutOfStock,
      isChangeStatusProduct,
      selectedCategoryId,
      errorMessage,
      currentServiceCode,
      selectedProduct,
      productDetailStatus);

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryStateImplCopyWith<_$CategoryStateImpl> get copyWith =>
      __$$CategoryStateImplCopyWithImpl<_$CategoryStateImpl>(this, _$identity);
}

abstract class _CategoryState implements CategoryState {
  const factory _CategoryState(
          {required final CategoryStatus categoryStatus,
          required final CategoryStatusInner categoryStatusInner,
          required final List<CategoryModel> categories,
          required final List<CategoryModel> parentCategories,
          required final List<CategoryModel> childCategories,
          required final List<ProductResponseModel> products,
          required final List<ProductResponseModel> addons,
          required final List<int> selectedAddonIds,
          required final IsMarkingOutOfStock isMarkingOutOfStock,
          required final IsChangeStatusProduct isChangeStatusProduct,
          required final int? selectedCategoryId,
          final String? errorMessage,
          final String? currentServiceCode,
          final ProductDetailResponseModel? selectedProduct,
          required final IsProductDetailStatus productDetailStatus}) =
      _$CategoryStateImpl;

  @override
  CategoryStatus get categoryStatus;
  @override
  CategoryStatusInner get categoryStatusInner;
  @override
  List<CategoryModel> get categories;
  @override
  List<CategoryModel> get parentCategories;
  @override
  List<CategoryModel> get childCategories;
  @override
  List<ProductResponseModel> get products;
  @override
  List<ProductResponseModel> get addons;
  @override
  List<int> get selectedAddonIds;
  @override
  IsMarkingOutOfStock get isMarkingOutOfStock;
  @override
  IsChangeStatusProduct get isChangeStatusProduct;
  @override
  int? get selectedCategoryId;
  @override
  String? get errorMessage;
  @override
  String? get currentServiceCode;
  @override
  ProductDetailResponseModel? get selectedProduct;
  @override
  IsProductDetailStatus get productDetailStatus;

  /// Create a copy of CategoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryStateImplCopyWith<_$CategoryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
