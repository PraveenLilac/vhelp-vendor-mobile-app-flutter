import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/category_list.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/sizedbox_util.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/toogle_custom_buttom.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/add_product.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_inner_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

// Dummy restaurant items
final List<RestaurantItem> dummyItems = [
  RestaurantItem(
    id: "1",
    name: "Chicken Biryani",
    imageUrl:
        "https://images.immediate.co.uk/production/volatile/sites/30/2023/06/Ultraprocessed-food-58d54c3.jpg?quality=90&resize=440,400",
    type: "Non Veg",
    price: "AED 10",
  ),
  RestaurantItem(
    id: "2",
    name: "Paneer Butter Masala",
    imageUrl:
        "https://images.immediate.co.uk/production/volatile/sites/30/2023/06/Ultraprocessed-food-58d54c3.jpg?quality=90&resize=440,400",
    type: "Veg",
    price: "AED 15",
  ),
  RestaurantItem(
    id: "3",
    name: "Mutton Kebab",
    imageUrl:
        "https://images.immediate.co.uk/production/volatile/sites/30/2023/06/Ultraprocessed-food-58d54c3.jpg?quality=90&resize=440,400",
    type: "Non Veg",
    price: "AED 20",
  ),
];

class RestaurantItemListScreen extends StatefulWidget {
  final String? catName;
  final String? catId;
  const RestaurantItemListScreen({super.key, this.catId, this.catName});

  @override
  State<RestaurantItemListScreen> createState() =>
      _RestaurantItemListScreenState();
}

class _RestaurantItemListScreenState extends State<RestaurantItemListScreen> {
  final Map<int, bool> recommendedStatus = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: SvgPicture.asset(Images.left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "${widget.catName} (${dummyItems.length})",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        itemCount: dummyItems.length,
        itemBuilder: (context, index) {
          final item = dummyItems[index];
          recommendedStatus.putIfAbsent(index, () => true);

          return GestureDetector(
            onTap: () {
              CustomNavigator.navigate(RestaurantDetailPage(
                  itemId: item.id.toString(), itemName: item.name));
            },
            child: CardContainer(
              color: Theme.of(context).cardColor,
              radius: BorderRadius.circular(16),
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        item.imageUrl,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: poppinsMedium600.copyWith(
                              fontSize: 16,
                              color: Theme.of(context).shadowColor,
                            ),
                          ),
                          SizedBox(width: 16),
                          Text(
                            item.type,
                            style: poppinsRegular.copyWith(
                              fontSize: 14,
                              color: Theme.of(context).shadowColor,
                            ),
                          ),
                          SizedBox(width: 16),
                          Text(
                            item.price,
                            style: poppinsMedium.copyWith(
                              fontSize: 14,
                              color: Theme.of(context).shadowColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        PopupMenuButton<String>(
                          icon: Icon(Icons.more_vert),
                          itemBuilder: (BuildContext context) => [
                            const PopupMenuItem(
                              value: "edit",
                              child: Text("Edit"),
                            ),
                            const PopupMenuItem(
                              value: "hide",
                              child: Text("Hide"),
                            ),
                            const PopupMenuItem(
                              value: "delete",
                              child: Text(
                                "Delete",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                          onSelected: (value) {
                            // Handle action
                          },
                        ),
                        SizedBox(width: 16),
                        CustomToggleButton(
                          initialValue: true,
                          onTapOn: () {
                            print("Switched ON");
                          },
                          onTapOff: () {
                            print("Switched OFF");
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        transparent: true,
        buttonText: "+ Add New Item",
        height: 60,
        margin: const EdgeInsets.all(16),
        onPressed: () {
          CustomNavigator.navigate(ProductFormPage());
        },
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }
}
