import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/sizedbox_util.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/image_view/image_view.dart';

class RestaurantDetailPage extends StatefulWidget {
  final String? itemName;
  final String? itemId;
  final bool? mostBooked;
  final bool? isRecommended;
  final bool? isSpecialOffer;
  const RestaurantDetailPage(
      {super.key,
      required this.itemName,
      required this.itemId,
      this.mostBooked,
      this.isRecommended,
      this.isSpecialOffer});
  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  final List<String> images = [
    'https://via.placeholder.com/400x300',
    'https://via.placeholder.com/400x300/ff7f7f',
    'https://via.placeholder.com/400x300/87ceeb',
  ];

  int currentIndex = 0;

  final restaurantName = "Delicious Bites";
  final restaurantDescription =
      "A cozy place serving delicious meals with a variety of flavors.";
  final restaurantRating = 4.5;

  final offers = [
    {"title": "10% off", "description": "Valid till end of the month"},
    {"title": "Free Dessert", "description": "On orders above AED 100"},
  ];

  final menuItems = [
    {"name": "Grilled Chicken", "price": 45.00},
    {"name": "Pasta Carbonara", "price": 35.00},
    {"name": "Caesar Salad", "price": 25.00},
    {"name": "Tiramisu", "price": 15.00},
  ];

  @override
  void initState() {
    super.initState();
    context.read<CategoryBloc>().add(
          CategoryEvent.getAProduct(id: int.parse(widget.itemId!)),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            final product = state.selectedProduct;
            return Text(
              product?.name ?? widget.itemName ?? '',
              style: poppinsBold.copyWith(
                fontSize: 22,
                color: Theme.of(context).primaryColor,
              ),
            );
          },
        ),
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: 40,
            height: 40,
            margin: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.7),
            ),
            child: Center(
              child:
                  Icon(Icons.arrow_back, color: Theme.of(context).primaryColor),
            ),
          ),
        ),
      ),
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          final product = state.selectedProduct;
          if (state.productDetailStatus == IsProductDetailStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (product == null) {
            return const Center(child: Text("No product found"));
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                if (product.imageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                    child: Image.network(
                      product.imageUrl!,
                      height: 260,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 260,
                        color: Colors.grey.shade200,
                        child: Icon(Icons.error, size: 48),
                      ),
                    ),
                  ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.PADDING_SIZE_DEFAULT,
                    vertical: Dimensions.PADDING_SIZE_DEFAULT,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Name
                      Text(
                        product.name ?? "",
                        style: poppinsBold.copyWith(
                          fontSize: 26,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                      // Description
                      if (product.description != null &&
                          product.description!.isNotEmpty)
                        Text(
                          product.description!,
                          style: poppinsRegular.copyWith(
                            fontSize: Dimensions.fontSizeDefault,
                            color: Theme.of(context).shadowColor,
                          ),
                        ),
                      SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                      // Price & Veg/Non-Veg
                      Row(
                        children: [
                          Text(
                            'Price: AED ${product.baseActualPrice ?? ""}',
                            style: poppinsMedium.copyWith(
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 16),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: product.isVeg == 1
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              product.isVeg == 1 ? "Veg" : "Non Veg",
                              style: poppinsMedium600.copyWith(
                                fontSize: 16,
                                color: product.isVeg == 1
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedboxUtil.SizeH(Dimensions.MESSAGE_INPUT_LENGTH),
                      // Variants
                      if (product.variants != null &&
                          product.variants!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Variants',
                              style: poppinsMedium600.copyWith(
                                fontSize: 20,
                                color: Theme.of(context).shadowColor,
                              ),
                            ),
                            SizedBox(height: 8),
                            ...product.variants!.map((variant) => Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 2,
                                  margin: EdgeInsets.symmetric(vertical: 6),
                                  child: ListTile(
                                    leading: variant.imageUrl != null
                                        ? ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Image.network(
                                              variant.imageUrl!,
                                              width: 48,
                                              height: 48,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Icon(Icons.broken_image),
                                            ),
                                          )
                                        : Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade300,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Icon(Icons.fastfood),
                                          ),
                                    title: Text(variant.name ?? ""),
                                    subtitle: Text(
                                        'AED ${variant.actualPrice ?? ""}'),
                                  ),
                                )),
                          ],
                        ),
                      // Addons
                      if (product.addons != null && product.addons!.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 18),
                            Text(
                              'Addons',
                              style: poppinsMedium600.copyWith(
                                fontSize: 20,
                                color: Theme.of(context).shadowColor,
                              ),
                            ),
                            SizedBox(height: 8),
                            ...product.addons!.map((addon) => Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 2,
                                  margin: EdgeInsets.symmetric(vertical: 6),
                                  child: ListTile(
                                    leading: addon.imageUrl != null
                                        ? ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Image.network(
                                              addon.imageUrl!,
                                              width: 48,
                                              height: 48,
                                              fit: BoxFit.cover,
                                              errorBuilder: (context, error,
                                                      stackTrace) =>
                                                  Icon(Icons.broken_image),
                                            ),
                                          )
                                        : Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade300,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Icon(Icons.fastfood),
                                          ),
                                    title: Text(addon.name ?? ""),
                                    subtitle: Text(
                                        'AED ${addon.baseActualPrice ?? ""}'),
                                  ),
                                )),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class RestaurantDetailShimmer extends StatelessWidget {
  const RestaurantDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final baseColor = Colors.grey.shade300;
    final highlightColor = Colors.grey.shade100;

    return SingleChildScrollView(
      child: Column(
        children: [
          Shimmer.fromColors(
            baseColor: baseColor,
            highlightColor: highlightColor,
            child: Container(
              height: 300,
              width: double.infinity,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(8, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Container(
                    height: 16,
                    width: double.infinity,
                    color: Colors.grey,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
