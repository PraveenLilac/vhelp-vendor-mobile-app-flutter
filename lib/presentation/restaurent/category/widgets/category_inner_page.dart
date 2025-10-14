import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: Text('${widget.itemName}'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: 40,
            height: 40,
            margin: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white24,
            ),
            child: Center(
              child: Icon(Icons.arrow_back, color: Theme.of(context).cardColor),
            ),
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CarouselSlider.builder(
                  itemCount: images.length,
                  options: CarouselOptions(
                    height: 300.0,
                    autoPlay: true,
                    viewportFraction: 1.0,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                  itemBuilder: (context, index, realIndex) {
                    return GestureDetector(
                      onTap: () => CustomNavigator.navigate(
                          FullScreenImagePage(singleImagePath: images[index])),
                      child: Image.network(
                        images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.error),
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(images.length, (index) {
                      return Container(
                        width: 8.0,
                        height: 8.0,
                        margin: EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentIndex == index
                              ? Theme.of(context).primaryColor
                              : Colors.grey,
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurantName,
                    style: poppinsBold.copyWith(
                      fontSize: 24,
                      color: Theme.of(context).shadowColor,
                    ),
                  ),
                  SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                  Text(
                    restaurantDescription,
                    style: poppinsRegular.copyWith(
                      fontSize: Dimensions.fontSizeDefault,
                      color: Theme.of(context).shadowColor,
                    ),
                  ),
                  SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                  Text(
                    'Ratings: $restaurantRating / 5.0',
                    style: poppinsMedium.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                  Text(
                    'Offers',
                    style: poppinsMedium600.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                      color: Theme.of(context).shadowColor,
                    ),
                  ),
                  ...offers.map((offer) {
                    return ListTile(
                      leading: Icon(Icons.local_offer,
                          color: Theme.of(context).primaryColor),
                      title: Text(offer['title']!),
                      subtitle: Text(offer['description']!),
                    );
                  }).toList(),
                  SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                  Text(
                    'Menu',
                    style: poppinsMedium600.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                      color: Theme.of(context).shadowColor,
                    ),
                  ),
                  SizedboxUtil.SizeH(Dimensions.SIZEDBOX_HEIGHT_SMALL),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 3,
                      mainAxisSpacing: Dimensions.PADDING_SIZE_SMALL,
                      crossAxisSpacing: Dimensions.PADDING_SIZE_SMALL,
                    ),
                    itemCount: menuItems.length,
                    itemBuilder: (context, index) {
                      final menuItem = menuItems[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(
                              Dimensions.RADIUS_EXTRA_LARGE),
                        ),
                        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              menuItem['name'].toString(),
                              style: poppinsMedium.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).shadowColor,
                              ),
                            ),
                            SizedboxUtil.SizeH(
                                Dimensions.PADDING_SIZE_EXTRA_SMALL),
                            Text(
                              'AED ${menuItem['price']!}',
                              style: poppinsRegular.copyWith(
                                fontSize: Dimensions.fontSizeExtraSmall,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            SizedboxUtil.SizeH(
                                Dimensions.PADDING_SIZE_EXTRA_SMALL),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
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
