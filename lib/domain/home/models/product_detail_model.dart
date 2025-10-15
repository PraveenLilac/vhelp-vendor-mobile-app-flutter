class ProductDetailResponseModel {
    ProductDetailResponseModel({
         this.id,
         this.serviceId,
         this.productType,
         this.name,
         this.description,
         this.categoryId,
         this.subCategoryId,
         this.vendorId,
         this.image,
         this.imageAlt,
         this.isVeg,
         this.isDeal,
         this.isRecommended,
         this.isSpecialOffer,
         this.isMostBooked,
         this.baseActualPrice,
         this.baseSalePrice,
         this.baseShopPrice,
         this.sortOrder,
         this.isOutOfStock,
         this.isAdminApproved,
         this.status,
         this.createdBy,
         this.deletedAt,
         this.createdAt,
         this.updatedAt,
         this.imageUrl,
         this.variants,
         this.addons,
         this.pivot,
    });

    final int? id;
    final int? serviceId;
    final String? productType;
    final String? name;
    final String? description;
    final int? categoryId;
    final dynamic subCategoryId;
    final int? vendorId;
    final String? image;
    final dynamic imageAlt;
    final int? isVeg;
    final int? isDeal;
    final int? isRecommended;
    final int? isSpecialOffer;
    final int? isMostBooked;
    final String? baseActualPrice;
    final String? baseSalePrice;
    final String? baseShopPrice;
    final int? sortOrder;
    final int? isOutOfStock;
    final int? isAdminApproved;
    final int? status;
    final dynamic createdBy;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final String? imageUrl;
    final List<Variant>? variants;
    final List<ProductDetailResponseModel>? addons;
    final Pivot? pivot;

    factory ProductDetailResponseModel.fromJson(Map<String, dynamic> json){ 
        return ProductDetailResponseModel(
            id: json["id"],
            serviceId: json["service_id"],
            productType: json["product_type"],
            name: json["name"],
            description: json["description"],
            categoryId: json["category_id"],
            subCategoryId: json["sub_category_id"],
            vendorId: json["vendor_id"],
            image: json["image"],
            imageAlt: json["image_alt"],
            isVeg: json["is_veg"],
            isDeal: json["is_deal"],
            isRecommended: json["is_recommended"],
            isSpecialOffer: json["is_special_offer"],
            isMostBooked: json["is_most_booked"],
            baseActualPrice: json["base_actual_price"],
            baseSalePrice: json["base_sale_price"],
            baseShopPrice: json["base_shop_price"],
            sortOrder: json["sort_order"],
            isOutOfStock: json["is_out_of_stock"],
            isAdminApproved: json["is_admin_approved"],
            status: json["status"],
            createdBy: json["created_by"],
            deletedAt: json["deleted_at"],
            createdAt: DateTime.tryParse(json["created_at"] ?? ""),
            updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
            imageUrl: json["image_url"],
            variants: json["variants"] == null ? [] : List<Variant>.from(json["variants"]!.map((x) => Variant.fromJson(x))),
            addons: json["addons"] == null ? [] : List<ProductDetailResponseModel>.from(json["addons"]!.map((x) => ProductDetailResponseModel.fromJson(x))),
            pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "service_id": serviceId,
        "product_type": productType,
        "name": name,
        "description": description,
        "category_id": categoryId,
        "sub_category_id": subCategoryId,
        "vendor_id": vendorId,
        "image": image,
        "image_alt": imageAlt,
        "is_veg": isVeg,
        "is_deal": isDeal,
        "is_recommended": isRecommended,
        "is_special_offer": isSpecialOffer,
        "is_most_booked": isMostBooked,
        "base_actual_price": baseActualPrice,
        "base_sale_price": baseSalePrice,
        "base_shop_price": baseShopPrice,
        "sort_order": sortOrder,
        "is_out_of_stock": isOutOfStock,
        "is_admin_approved": isAdminApproved,
        "status": status,
        "created_by": createdBy,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "image_url": imageUrl,
        "variants": variants?.map((x) => x?.toJson()).toList(),
        "addons": addons?.map((x) => x?.toJson()).toList(),
        "pivot": pivot?.toJson(),
    };

}

class Pivot {
    Pivot({
         this.productHeadId,
         this.addonId,
    });

    final int? productHeadId;
    final int? addonId;

    factory Pivot.fromJson(Map<String, dynamic> json){ 
        return Pivot(
            productHeadId: json["product_head_id"],
            addonId: json["addon_id"],
        );
    }

    Map<String, dynamic> toJson() => {
        "product_head_id": productHeadId,
        "addon_id": addonId,
    };

}

class Variant {
    Variant({
         this.id,
         this.serviceId,
         this.productType,
         this.name,
         this.productHeadId,
         this.image,
         this.imageAlt,
         this.actualPrice,
         this.salePrice,
         this.isOfferProduct,
         this.offerPrice,
         this.offerLimitPerUser,
         this.shopPrice,
         this.unitType,
         this.unit,
         this.isAddon,
         this.sortOrder,
         this.isAdminApproved,
         this.status,
         this.createdBy,
         this.deletedAt,
         this.createdAt,
         this.updatedAt,
         this.imageUrl,
    });

    final int? id;
    final int? serviceId;
    final String? productType;
    final String? name;
    final int? productHeadId;
    final String? image;
    final dynamic imageAlt;
    final String? actualPrice;
    final String? salePrice;
    final int? isOfferProduct;
    final dynamic offerPrice;
    final int? offerLimitPerUser;
    final String? shopPrice;
    final dynamic unitType;
    final dynamic unit;
    final int? isAddon;
    final int? sortOrder;
    final int? isAdminApproved;
    final int? status;
    final dynamic createdBy;
    final dynamic deletedAt;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final String? imageUrl;

    factory Variant.fromJson(Map<String, dynamic> json){ 
        return Variant(
            id: json["id"],
            serviceId: json["service_id"],
            productType: json["product_type"],
            name: json["name"],
            productHeadId: json["product_head_id"],
            image: json["image"],
            imageAlt: json["image_alt"],
            actualPrice: json["actual_price"],
            salePrice: json["sale_price"],
            isOfferProduct: json["is_offer_product"],
            offerPrice: json["offer_price"],
            offerLimitPerUser: json["offer_limit_per_user"],
            shopPrice: json["shop_price"],
            unitType: json["unit_type"],
            unit: json["unit"],
            isAddon: json["is_addon"],
            sortOrder: json["sort_order"],
            isAdminApproved: json["is_admin_approved"],
            status: json["status"],
            createdBy: json["created_by"],
            deletedAt: json["deleted_at"],
            createdAt: DateTime.tryParse(json["created_at"] ?? ""),
            updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
            imageUrl: json["image_url"],
        );
    }

    Map<String, dynamic> toJson() => {
        "id": id,
        "service_id": serviceId,
        "product_type": productType,
        "name": name,
        "product_head_id": productHeadId,
        "image": image,
        "image_alt": imageAlt,
        "actual_price": actualPrice,
        "sale_price": salePrice,
        "is_offer_product": isOfferProduct,
        "offer_price": offerPrice,
        "offer_limit_per_user": offerLimitPerUser,
        "shop_price": shopPrice,
        "unit_type": unitType,
        "unit": unit,
        "is_addon": isAddon,
        "sort_order": sortOrder,
        "is_admin_approved": isAdminApproved,
        "status": status,
        "created_by": createdBy,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "image_url": imageUrl,
    };

}
