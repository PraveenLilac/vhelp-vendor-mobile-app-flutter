class VendorOrderNotificationResponseModel {
  final int errorcode;
  final String errormessage;
  final List<VendorOrderNotificationModel> data;

  VendorOrderNotificationResponseModel({
    required this.errorcode,
    required this.errormessage,
    required this.data,
  });

  factory VendorOrderNotificationResponseModel.fromJson(
      Map<String, dynamic> json) {
    return VendorOrderNotificationResponseModel(
      errorcode: json['errorcode'] ?? 0,
      errormessage: json['errormessage'] ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => VendorOrderNotificationModel.fromJson(item))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'errorcode': errorcode,
      'errormessage': errormessage,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }

  bool get isSuccess => errorcode == 0;
}

class VendorOrderNotificationModel {
  VendorOrderNotificationModel({
    required this.id,
    required this.vendorId,
    required this.flowCode,
    required this.serviceId,
    required this.orderNumber,
    required this.notifiableId,
    required this.notifiableType,
    required this.orderId,
    required this.notifyStatus,
    required this.vendorPerformedStatus,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.orderInfo,
  });

  final int? id;
  final int? vendorId;
  final String? flowCode;
  final int? serviceId;
  final String? orderNumber;
  final int? notifiableId;
  final String? notifiableType;
  final int? orderId;
  final String? notifyStatus;
  final String? vendorPerformedStatus;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final OrderInfo? orderInfo;

  factory VendorOrderNotificationModel.fromJson(Map<String, dynamic> json) {
    return VendorOrderNotificationModel(
      id: json["id"],
      vendorId: json["vendor_id"],
      flowCode: json["flow_code"],
      serviceId: json["service_id"],
      orderNumber: json["order_number"],
      notifiableId: json["notifiable_id"],
      notifiableType: json["notifiable_type"],
      orderId: json["order_id"],
      notifyStatus: json["notify_status"],
      vendorPerformedStatus: json["vendor_performed_status"],
      status: json["status"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      orderInfo: json["order_info"] == null
          ? null
          : OrderInfo.fromJson(json["order_info"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "vendor_id": vendorId,
        "flow_code": flowCode,
        "service_id": serviceId,
        "order_number": orderNumber,
        "notifiable_id": notifiableId,
        "notifiable_type": notifiableType,
        "order_id": orderId,
        "notify_status": notifyStatus,
        "vendor_performed_status": vendorPerformedStatus,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "order_info": orderInfo?.toJson(),
      };
}

class OrderInfo {
  OrderInfo({
    required this.id,
    required this.orderableId,
    required this.orderableType,
    required this.userId,
    required this.serviceId,
    required this.flowCode,
    required this.orderNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.orderable,
    required this.latestValidOrderTransaction,
  });

  final int? id;
  final int? orderableId;
  final String? orderableType;
  final int? userId;
  final int? serviceId;
  final String? flowCode;
  final String? orderNumber;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Orderable? orderable;
  final LatestValidOrderTransaction? latestValidOrderTransaction;

  factory OrderInfo.fromJson(Map<String, dynamic> json) {
    return OrderInfo(
      id: json["id"],
      orderableId: json["orderable_id"],
      orderableType: json["orderable_type"],
      userId: json["user_id"],
      serviceId: json["service_id"],
      flowCode: json["flow_code"],
      orderNumber: json["order_number"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      orderable: json["orderable"] == null
          ? null
          : Orderable.fromJson(json["orderable"]),
      latestValidOrderTransaction:
          json["latest_valid_order_transaction"] == null
              ? null
              : LatestValidOrderTransaction.fromJson(
                  json["latest_valid_order_transaction"]),
    );
  }

  get formattedTimeSlotDate => null;

  Map<String, dynamic> toJson() => {
        "id": id,
        "orderable_id": orderableId,
        "orderable_type": orderableType,
        "user_id": userId,
        "service_id": serviceId,
        "flow_code": flowCode,
        "order_number": orderNumber,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "orderable": orderable?.toJson(),
        "latest_valid_order_transaction": latestValidOrderTransaction?.toJson(),
      };
}

class LatestValidOrderTransaction {
  LatestValidOrderTransaction({
    required this.id,
    required this.orderId,
    required this.orderNumber,
    required this.transactionNumber,
    required this.serviceId,
    required this.userId,
    required this.vendorId,
    required this.amount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.status,
    required this.details,
    required this.isLatestValidTransaction,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.formattedCreatedAt,
  });

  final int? id;
  final int? orderId;
  final String? orderNumber;
  final String? transactionNumber;
  final int? serviceId;
  final int? userId;
  final dynamic vendorId;
  final String? amount;
  final String? paymentStatus;
  final String? paymentMethod;
  final dynamic status;
  final dynamic details;
  final int? isLatestValidTransaction;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? formattedCreatedAt;

  factory LatestValidOrderTransaction.fromJson(Map<String, dynamic> json) {
    return LatestValidOrderTransaction(
      id: json["id"],
      orderId: json["order_id"],
      orderNumber: json["order_number"],
      transactionNumber: json["transaction_number"],
      serviceId: json["service_id"],
      userId: json["user_id"],
      vendorId: json["vendor_id"],
      amount: json["amount"],
      paymentStatus: json["payment_status"],
      paymentMethod: json["payment_method"],
      status: json["status"],
      details: json["details"],
      isLatestValidTransaction: json["is_latest_valid_transaction"],
      deletedAt: json["deleted_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      formattedCreatedAt: json["formatted_created_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "order_number": orderNumber,
        "transaction_number": transactionNumber,
        "service_id": serviceId,
        "user_id": userId,
        "vendor_id": vendorId,
        "amount": amount,
        "payment_status": paymentStatus,
        "payment_method": paymentMethod,
        "status": status,
        "details": details,
        "is_latest_valid_transaction": isLatestValidTransaction,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "formatted_created_at": formattedCreatedAt,
      };
}

class Orderable {
  Orderable({
    required this.id,
    required this.serviceId,
    required this.orderType,
    required this.orderNumber,
    required this.orderDate,
    required this.userId,
    required this.vendorId,
    required this.cookingInstruction,
    required this.deliveryInstruction,
    required this.deliveryPartnerId,
    required this.shopLat,
    required this.shopLong,
    required this.userLat,
    required this.userLong,
    required this.distance,
    required this.estimatePreparationTime,
    required this.estimateDeliveryTime,
    required this.preparationStartTime,
    required this.preparationEndTime,
    required this.deliveryStartTime,
    required this.deliveryEndTime,
    required this.actualPreparationTime,
    required this.actualDeliveredTime,
    required this.totalQty,
    required this.tip,
    required this.deliveryFee,
    required this.deliveryType,
    required this.couponId,
    required this.couponDiscount,
    required this.totalSurgeAmt,
    required this.platformFee,
    required this.additionalAmt,
    required this.totalActualPrice,
    required this.totalSalePrice,
    required this.totalShopPrice,
    required this.orderTotal,
    required this.payableAmount,
    required this.status,
    required this.remarks,
    required this.paymentStatus,
    required this.shippingAddress,
    required this.billingAddress,
    required this.userLatitude,
    required this.userLongitude,
    required this.addressFromLatLng,
    required this.addressCityId,
    required this.addressAreaId,
    required this.isOrderUpdated,
    required this.updatedOrderNumber,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.orderItems,
    required this.user,
  });

  final int? id;
  final int? serviceId;
  final String? orderType;
  final String? orderNumber;
  final DateTime? orderDate;
  final int? userId;
  final int? vendorId;
  final dynamic cookingInstruction;
  final dynamic deliveryInstruction;
  final dynamic deliveryPartnerId;
  final dynamic shopLat;
  final dynamic shopLong;
  final String? userLat;
  final String? userLong;
  final String? distance;
  final dynamic estimatePreparationTime;
  final dynamic estimateDeliveryTime;
  final dynamic preparationStartTime;
  final dynamic preparationEndTime;
  final dynamic deliveryStartTime;
  final dynamic deliveryEndTime;
  final dynamic actualPreparationTime;
  final dynamic actualDeliveredTime;
  final int? totalQty;
  final String? tip;
  final String? deliveryFee;
  final dynamic deliveryType;
  final dynamic couponId;
  final String? couponDiscount;
  final String? totalSurgeAmt;
  final String? platformFee;
  final String? additionalAmt;
  final String? totalActualPrice;
  final String? totalSalePrice;
  final String? totalShopPrice;
  final String? orderTotal;
  final String? payableAmount;
  final String? status;
  final dynamic remarks;
  final String? paymentStatus;
  final String? shippingAddress;
  final String? billingAddress;
  final String? userLatitude;
  final String? userLongitude;
  final String? addressFromLatLng;
  final int? addressCityId;
  final int? addressAreaId;
  final int? isOrderUpdated;
  final int? updatedOrderNumber;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<OrderItem> orderItems;
  final User? user;

  factory Orderable.fromJson(Map<String, dynamic> json) {
    return Orderable(
      id: json["id"],
      serviceId: json["service_id"],
      orderType: json["order_type"],
      orderNumber: json["order_number"],
      orderDate: DateTime.tryParse(json["order_date"] ?? ""),
      userId: json["user_id"],
      vendorId: json["vendor_id"],
      cookingInstruction: json["cooking_instruction"],
      deliveryInstruction: json["delivery_instruction"],
      deliveryPartnerId: json["delivery_partner_id"],
      shopLat: json["shop_lat"],
      shopLong: json["shop_long"],
      userLat: json["user_lat"],
      userLong: json["user_long"],
      distance: json["distance"],
      estimatePreparationTime: json["estimate_preparation_time"],
      estimateDeliveryTime: json["estimate_delivery_time"],
      preparationStartTime: json["preparation_start_time"],
      preparationEndTime: json["preparation_end_time"],
      deliveryStartTime: json["delivery_start_time"],
      deliveryEndTime: json["delivery_end_time"],
      actualPreparationTime: json["actual_preparation_time"],
      actualDeliveredTime: json["actual_delivered_time"],
      totalQty: json["total_qty"],
      tip: json["tip"],
      deliveryFee: json["delivery_fee"],
      deliveryType: json["delivery_type"],
      couponId: json["coupon_id"],
      couponDiscount: json["coupon_discount"],
      totalSurgeAmt: json["total_surge_amt"],
      platformFee: json["platform_fee"],
      additionalAmt: json["additional_amt"],
      totalActualPrice: json["total_actual_price"],
      totalSalePrice: json["total_sale_price"],
      totalShopPrice: json["total_shop_price"],
      orderTotal: json["order_total"],
      payableAmount: json["payable_amount"],
      status: json["status"],
      remarks: json["remarks"],
      paymentStatus: json["payment_status"],
      shippingAddress: json["shipping_address"],
      billingAddress: json["billing_address"],
      userLatitude: json["user_latitude"],
      userLongitude: json["user_longitude"],
      addressFromLatLng: json["address_from_lat_lng"],
      addressCityId: json["address_city_id"],
      addressAreaId: json["address_area_id"],
      isOrderUpdated: json["is_order_updated"],
      updatedOrderNumber: json["updated_order_number"],
      deletedAt: json["deleted_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      orderItems: json["order_items"] == null
          ? []
          : List<OrderItem>.from(
              json["order_items"]!.map((x) => OrderItem.fromJson(x))),
      user: json["user"] == null ? null : User.fromJson(json["user"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "service_id": serviceId,
        "order_type": orderType,
        "order_number": orderNumber,
        "order_date": orderDate?.toIso8601String(),
        "user_id": userId,
        "vendor_id": vendorId,
        "cooking_instruction": cookingInstruction,
        "delivery_instruction": deliveryInstruction,
        "delivery_partner_id": deliveryPartnerId,
        "shop_lat": shopLat,
        "shop_long": shopLong,
        "user_lat": userLat,
        "user_long": userLong,
        "distance": distance,
        "estimate_preparation_time": estimatePreparationTime,
        "estimate_delivery_time": estimateDeliveryTime,
        "preparation_start_time": preparationStartTime,
        "preparation_end_time": preparationEndTime,
        "delivery_start_time": deliveryStartTime,
        "delivery_end_time": deliveryEndTime,
        "actual_preparation_time": actualPreparationTime,
        "actual_delivered_time": actualDeliveredTime,
        "total_qty": totalQty,
        "tip": tip,
        "delivery_fee": deliveryFee,
        "delivery_type": deliveryType,
        "coupon_id": couponId,
        "coupon_discount": couponDiscount,
        "total_surge_amt": totalSurgeAmt,
        "platform_fee": platformFee,
        "additional_amt": additionalAmt,
        "total_actual_price": totalActualPrice,
        "total_sale_price": totalSalePrice,
        "total_shop_price": totalShopPrice,
        "order_total": orderTotal,
        "payable_amount": payableAmount,
        "status": status,
        "remarks": remarks,
        "payment_status": paymentStatus,
        "shipping_address": shippingAddress,
        "billing_address": billingAddress,
        "user_latitude": userLatitude,
        "user_longitude": userLongitude,
        "address_from_lat_lng": addressFromLatLng,
        "address_city_id": addressCityId,
        "address_area_id": addressAreaId,
        "is_order_updated": isOrderUpdated,
        "updated_order_number": updatedOrderNumber,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "order_items": orderItems.map((x) => x?.toJson()).toList(),
        "user": user?.toJson(),
      };
}

class OrderItem {
  OrderItem({
    required this.id,
    required this.orderId,
    required this.orderNumber,
    required this.userId,
    required this.vendorId,
    required this.productHeadId,
    required this.productVariantId,
    required this.actualPrice,
    required this.salePrice,
    required this.offerPrice,
    required this.shopPrice,
    required this.qty,
    required this.offerQty,
    required this.totalActualPrice,
    required this.totalSalePrice,
    required this.totalOfferPrice,
    required this.totalShopPrice,
    required this.totalPayable,
    required this.status,
    required this.isUpdatedItem,
    required this.isOutOfStock,
    required this.resolutionType,
    required this.replacementForItemId,
    required this.refundedAmount,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.productHead,
    required this.productVariant,
  });

  final int? id;
  final int? orderId;
  final String? orderNumber;
  final int? userId;
  final int? vendorId;
  final int? productHeadId;
  final int? productVariantId;
  final String? actualPrice;
  final String? salePrice;
  final dynamic offerPrice;
  final String? shopPrice;
  final int? qty;
  final String? offerQty;
  final String? totalActualPrice;
  final String? totalSalePrice;
  final String? totalOfferPrice;
  final String? totalShopPrice;
  final String? totalPayable;
  final String? status;
  final int? isUpdatedItem;
  final int? isOutOfStock;
  final String? resolutionType;
  final dynamic replacementForItemId;
  final dynamic refundedAmount;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final ProductHead? productHead;
  final ProductVariant? productVariant;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json["id"],
      orderId: json["order_id"],
      orderNumber: json["order_number"],
      userId: json["user_id"],
      vendorId: json["vendor_id"],
      productHeadId: json["product_head_id"],
      productVariantId: json["product_variant_id"],
      actualPrice: json["actual_price"],
      salePrice: json["sale_price"],
      offerPrice: json["offer_price"],
      shopPrice: json["shop_price"],
      qty: json["qty"],
      offerQty: json["offer_qty"],
      totalActualPrice: json["total_actual_price"],
      totalSalePrice: json["total_sale_price"],
      totalOfferPrice: json["total_offer_price"],
      totalShopPrice: json["total_shop_price"],
      totalPayable: json["total_payable"],
      status: json["status"],
      isUpdatedItem: json["is_updated_item"],
      isOutOfStock: json["is_out_of_stock"],
      resolutionType: json["resolution_type"],
      replacementForItemId: json["replacement_for_item_id"],
      refundedAmount: json["refunded_amount"],
      deletedAt: json["deleted_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      productHead: json["product_head"] == null
          ? null
          : ProductHead.fromJson(json["product_head"]),
      productVariant: json["product_variant"] == null
          ? null
          : ProductVariant.fromJson(json["product_variant"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "order_id": orderId,
        "order_number": orderNumber,
        "user_id": userId,
        "vendor_id": vendorId,
        "product_head_id": productHeadId,
        "product_variant_id": productVariantId,
        "actual_price": actualPrice,
        "sale_price": salePrice,
        "offer_price": offerPrice,
        "shop_price": shopPrice,
        "qty": qty,
        "offer_qty": offerQty,
        "total_actual_price": totalActualPrice,
        "total_sale_price": totalSalePrice,
        "total_offer_price": totalOfferPrice,
        "total_shop_price": totalShopPrice,
        "total_payable": totalPayable,
        "status": status,
        "is_updated_item": isUpdatedItem,
        "is_out_of_stock": isOutOfStock,
        "resolution_type": resolutionType,
        "replacement_for_item_id": replacementForItemId,
        "refunded_amount": refundedAmount,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "product_head": productHead?.toJson(),
        "product_variant": productVariant?.toJson(),
      };
}

class ProductHead {
  ProductHead({
    required this.id,
    required this.serviceId,
    required this.productType,
    required this.name,
    required this.description,
    required this.categoryId,
    required this.subCategoryId,
    required this.vendorId,
    required this.image,
    required this.imageAlt,
    required this.isVeg,
    required this.isDeal,
    required this.isRecommended,
    required this.isSpecialOffer,
    required this.isMostBooked,
    required this.baseActualPrice,
    required this.baseSalePrice,
    required this.baseShopPrice,
    required this.sortOrder,
    required this.isOutOfStock,
    required this.isAdminApproved,
    required this.status,
    required this.createdBy,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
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

  factory ProductHead.fromJson(Map<String, dynamic> json) {
    return ProductHead(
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
      };
}

class ProductVariant {
  ProductVariant({
    required this.id,
    required this.serviceId,
    required this.productType,
    required this.name,
    required this.productHeadId,
    required this.image,
    required this.imageAlt,
    required this.actualPrice,
    required this.salePrice,
    required this.isOfferProduct,
    required this.offerPrice,
    required this.offerLimitPerUser,
    required this.shopPrice,
    required this.unitType,
    required this.unit,
    required this.isAddon,
    required this.sortOrder,
    required this.isAdminApproved,
    required this.status,
    required this.createdBy,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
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

  factory ProductVariant.fromJson(Map<String, dynamic> json) {
    return ProductVariant(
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

class User {
  User({
    required this.id,
    required this.customerCode,
    required this.name,
    required this.email,
    required this.emailVerifiedAt,
    required this.mobile,
    required this.profileImage,
    required this.dob,
    required this.gender,
    required this.status,
    required this.registrationStatus,
    required this.type,
    required this.isCodEligible,
    required this.isAdmin,
    required this.referralCode,
    required this.walletAmount,
    required this.cancellationPenaltyAmount,
    required this.latitude,
    required this.longitude,
    required this.lastSearchedAddress,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.profileImageUrl,
    required this.formattedCreatedAt,
  });

  final int? id;
  final String? customerCode;
  final String? name;
  final String? email;
  final dynamic emailVerifiedAt;
  final String? mobile;
  final String? profileImage;
  final DateTime? dob;
  final String? gender;
  final String? status;
  final int? registrationStatus;
  final String? type;
  final int? isCodEligible;
  final int? isAdmin;
  final String? referralCode;
  final String? walletAmount;
  final String? cancellationPenaltyAmount;
  final String? latitude;
  final String? longitude;
  final String? lastSearchedAddress;
  final dynamic deletedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? profileImageUrl;
  final String? formattedCreatedAt;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      customerCode: json["customer_code"],
      name: json["name"],
      email: json["email"],
      emailVerifiedAt: json["email_verified_at"],
      mobile: json["mobile"],
      profileImage: json["profile_image"],
      dob: DateTime.tryParse(json["dob"] ?? ""),
      gender: json["gender"],
      status: json["status"],
      registrationStatus: json["registration_status"],
      type: json["type"],
      isCodEligible: json["is_cod_eligible"],
      isAdmin: json["is_admin"],
      referralCode: json["referral_code"],
      walletAmount: json["wallet_amount"],
      cancellationPenaltyAmount: json["cancellation_penalty_amount"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      lastSearchedAddress: json["last_searched_address"],
      deletedAt: json["deleted_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      profileImageUrl: json["profile_image_url"],
      formattedCreatedAt: json["formatted_created_at"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_code": customerCode,
        "name": name,
        "email": email,
        "email_verified_at": emailVerifiedAt,
        "mobile": mobile,
        "profile_image": profileImage,
        "dob":
            "${dob?.year.toString().padLeft(4, '0')}-${dob?.month.toString().padLeft(2, '0')}-${dob?.day.toString().padLeft(2, '0')}",
        "gender": gender,
        "status": status,
        "registration_status": registrationStatus,
        "type": type,
        "is_cod_eligible": isCodEligible,
        "is_admin": isAdmin,
        "referral_code": referralCode,
        "wallet_amount": walletAmount,
        "cancellation_penalty_amount": cancellationPenaltyAmount,
        "latitude": latitude,
        "longitude": longitude,
        "last_searched_address": lastSearchedAddress,
        "deleted_at": deletedAt,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "profile_image_url": profileImageUrl,
        "formatted_created_at": formattedCreatedAt,
      };
}
