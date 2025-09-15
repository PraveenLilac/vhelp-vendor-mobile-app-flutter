import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/product_varient_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/replace_item.dart';

class ReplacingItemsBottomSheet extends StatefulWidget {
  final double? heights;
  final List<OrderItem> orderItems;

  const ReplacingItemsBottomSheet({
    Key? key,
    this.heights,
    required this.orderItems,
  }) : super(key: key);

  @override
  State<ReplacingItemsBottomSheet> createState() =>
      _ReplacingItemsBottomSheetState();
}

class _ReplacingItemsBottomSheetState extends State<ReplacingItemsBottomSheet> {
  final TextEditingController commentsController = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  late List<OrderItem> orderItems;
  late List<OrderItem> filteredOrderItems;

  @override
  void initState() {
    super.initState();
    // Initialize with dummy data if orderItems is empty or add to existing items
    orderItems = widget.orderItems.isEmpty
        ? _getDummyOrderItems()
        : widget.orderItems
            .map((e) => OrderItem(
                  name: e.name,
                  quantity: e.quantity,
                  price: e.price,
                  isSelected: e.isSelected,
                ))
            .toList();

    // Add dummy items if we want more content
    if (orderItems.length < 8) {
      orderItems.addAll(_getDummyOrderItems());
    }

    filteredOrderItems = List.from(orderItems);
    searchController.addListener(_filterItems);
  }

  List<OrderItem> _getDummyOrderItems() {
    return [
      OrderItem(
        name: "Crispy Fried Chicken",
        quantity: "2",
        price: "₹299",
        isSelected: false,
      ),
      OrderItem(
        name: "Margherita Pizza",
        quantity: "1",
        price: "₹450",
        isSelected: false,
      ),
      OrderItem(
        name: "Chicken Biryani",
        quantity: "3",
        price: "₹380",
        isSelected: false,
      ),
      OrderItem(
        name: "Veg Burger",
        quantity: "2",
        price: "₹220",
        isSelected: false,
      ),
      OrderItem(
        name: "Fish Curry",
        quantity: "1",
        price: "₹320",
        isSelected: false,
      ),
      OrderItem(
        name: "Paneer Butter Masala",
        quantity: "2",
        price: "₹280",
        isSelected: false,
      ),
      OrderItem(
        name: "Chicken Tikka",
        quantity: "4",
        price: "₹350",
        isSelected: false,
      ),
      OrderItem(
        name: "Mutton Korma",
        quantity: "1",
        price: "₹420",
        isSelected: false,
      ),
      OrderItem(
        name: "Veg Fried Rice",
        quantity: "2",
        price: "₹180",
        isSelected: false,
      ),
      OrderItem(
        name: "Grilled Salmon",
        quantity: "1",
        price: "₹480",
        isSelected: false,
      ),
    ];
  }

  void _filterItems() {
    setState(() {
      if (searchController.text.isEmpty) {
        filteredOrderItems = List.from(orderItems);
      } else {
        filteredOrderItems = orderItems
            .where((item) => item.name
                .toLowerCase()
                .contains(searchController.text.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      height:
          widget.heights ?? height * 0.75, // Increased height for search bar
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: -100,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).cardColor,
                ),
                child: SvgPicture.asset(Images.close),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xff393048),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                    topRight: Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                  ),
                ),
                height: height * 0.065,
                child: Center(
                  child: Text(
                    "Replacing Items",
                    style: poppinsBold.copyWith(
                      color: Theme.of(context).cardColor,
                      fontSize: Dimensions.fontSizeExtraLarge,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                  color: Theme.of(context).cardColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "ID: #254683",
                            style: poppinsRegular.copyWith(
                              color: Colors.grey[500],
                              fontSize: Dimensions.fontSizeSmall,
                            ),
                          ),
                          Text(
                            "10:00 AM",
                            style: poppinsMedium.copyWith(
                              color: Colors.black87,
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText: "Search items...",
                            hintStyle: poppinsRegular.copyWith(
                              color: Colors.grey[500],
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey[500],
                              size: 20,
                            ),
                            suffixIcon: searchController.text.isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      searchController.clear();
                                    },
                                    child: Icon(
                                      Icons.clear,
                                      color: Colors.grey[500],
                                      size: 20,
                                    ),
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          style: poppinsRegular.copyWith(
                            color: Colors.black87,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      // Items count
                      Text(
                        "${filteredOrderItems.length} items found",
                        style: poppinsRegular.copyWith(
                          color: Colors.grey[600],
                          fontSize: Dimensions.fontSizeSmall,
                        ),
                      ),
                      SizedBox(height: 8),
                      Expanded(
                        child: filteredOrderItems.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.search_off,
                                      size: 48,
                                      color: Colors.grey[400],
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      "No items found",
                                      style: poppinsMedium.copyWith(
                                        color: Colors.grey[500],
                                        fontSize: Dimensions.fontSizeDefault,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "Try searching with different keywords",
                                      style: poppinsRegular.copyWith(
                                        color: Colors.grey[400],
                                        fontSize: Dimensions.fontSizeSmall,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                itemCount: filteredOrderItems.length,
                                itemBuilder: (context, index) =>
                                    _buildItemCard(filteredOrderItems[index]),
                              ),
                      ),

                      SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF24B47E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.zero,
                            elevation: 0,
                          ),
                          child: const Text(
                            'Submit',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(OrderItem item) {
    IconData getItemIcon(String itemName) {
      String name = itemName.toLowerCase();
      if (name.contains('chicken') || name.contains('mutton')) {
        return Icons.restaurant;
      } else if (name.contains('pizza')) {
        return Icons.local_pizza;
      } else if (name.contains('biryani') || name.contains('rice')) {
        return Icons.rice_bowl;
      } else if (name.contains('burger')) {
        return Icons.lunch_dining;
      } else if (name.contains('fish') || name.contains('salmon')) {
        return Icons.set_meal;
      } else if (name.contains('paneer') || name.contains('veg')) {
        return Icons.eco;
      } else {
        return Icons.fastfood;
      }
    }

    Color getItemColor(String itemName) {
      String name = itemName.toLowerCase();
      if (name.contains('chicken') || name.contains('mutton')) {
        return Colors.orange;
      } else if (name.contains('veg') || name.contains('paneer')) {
        return Colors.green;
      } else if (name.contains('fish') || name.contains('salmon')) {
        return Colors.blue;
      } else {
        return Colors.deepOrange;
      }
    }

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: item.isSelected
              ? Color(0xFF24B47E).withOpacity(0.5)
              : Colors.grey[200]!,
          width: item.isSelected ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          // Food Image Circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: getItemColor(item.name).withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              getItemIcon(item.name),
              color: getItemColor(item.name),
              size: 22,
            ),
          ),
          SizedBox(width: 12),
          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: poppinsMedium.copyWith(
                    color: Colors.black87,
                    fontSize: Dimensions.fontSizeDefault,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        "Qty: ${item.quantity}",
                        style: poppinsRegular.copyWith(
                          color: Colors.grey[700],
                          fontSize: Dimensions.fontSizeSmall,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      item.price,
                      style: poppinsBold.copyWith(
                        color: Color(0xFF24B47E),
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Checkbox
          GestureDetector(
            onTap: () {
              setState(() {
                item.isSelected = !item.isSelected;
              });
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color:
                      item.isSelected ? Color(0xFF24B47E) : Colors.grey[400]!,
                  width: 2,
                ),
                color: item.isSelected ? Color(0xFF24B47E) : Colors.transparent,
              ),
              child: item.isSelected
                  ? Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    commentsController.dispose();
    searchController.dispose();
    super.dispose();
  }
}
