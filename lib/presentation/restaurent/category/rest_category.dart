import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/bottom_sheet.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_details_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_inner_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class RestCategoryScreen extends StatefulWidget {
  const RestCategoryScreen({super.key});

  @override
  State<RestCategoryScreen> createState() => _RestCategoryScreenState();
}

class _RestCategoryScreenState extends State<RestCategoryScreen> {
  final List<Map<String, String>> dummyCategories = [
    {"id": "1", "title": "Appetizers"},
    {"id": "2", "title": "Main Course"},
    {"id": "3", "title": "Desserts"},
    {"id": "4", "title": "Beverages"},
    {"id": "5", "title": "Special Offers"},
  ];

  Widget shimmerItem() {
    return CardContainer(
      margin: EdgeInsets.only(
        right: Dimensions.PADDING_SIZE_DEFAULT,
        left: Dimensions.PADDING_SIZE_DEFAULT,
        bottom: Dimensions.PADDING_SIZE_DEFAULT,
      ),
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE - 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(width: 120, height: 16, color: Colors.grey.shade300),
          Container(width: 24, height: 24, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Categories",
      ),
      body: SingleChildScrollView(
        child: Column(
          children: dummyCategories.map((category) {
            return GestureDetector(
              onTap: () {
                CustomNavigator.navigate(RestaurantItemListScreen(
                    catId: category['id'], catName: category['title']));
                // Navigate to next screen or perform action
                print('Selected category: ${category['title']}');
              },
              child: CardContainer(
                margin: EdgeInsets.only(
                  right: Dimensions.PADDING_SIZE_DEFAULT,
                  left: Dimensions.PADDING_SIZE_DEFAULT,
                  bottom: Dimensions.PADDING_SIZE_DEFAULT,
                ),
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_LARGE - 2),
                radius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                color: Theme.of(context).cardColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      category['title']!,
                      style: poppinsMedium600.copyWith(
                        color: Theme.of(context).shadowColor,
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                    ),
                    SvgPicture.asset(Images.arrowangle),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        transparent: true,
        buttonText: "+ Add New Category",
        height: 60,
        margin: const EdgeInsets.all(16),
        onPressed: () => showCategoryBottomSheet(context, height: 300),
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }

// Usage function
  void showCategoryBottomSheet(BuildContext context, {double? height}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CategoryBottomSheet(heights: height),
    );
  }
}
