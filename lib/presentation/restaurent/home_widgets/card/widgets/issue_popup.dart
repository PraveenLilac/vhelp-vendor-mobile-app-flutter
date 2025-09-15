import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/product_varient_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/replace_item.dart';

class MarkOutOfStockBottomSheet extends StatefulWidget {
  final double? heights;
  final List<OrderItem> orderItems;

  const MarkOutOfStockBottomSheet({
    Key? key,
    this.heights,
    required this.orderItems,
  }) : super(key: key);

  @override
  State<MarkOutOfStockBottomSheet> createState() =>
      _MarkOutOfStockBottomSheetState();
}

class _MarkOutOfStockBottomSheetState extends State<MarkOutOfStockBottomSheet> {
  final TextEditingController commentsController = TextEditingController();
  late List<OrderItem> orderItems;

  @override
  void initState() {
    super.initState();
    orderItems = widget.orderItems
        .map((e) => OrderItem(
              name: e.name,
              quantity: e.quantity,
              price: e.price,
              isSelected: e.isSelected,
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: widget.heights ?? height * 0.6,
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
                    "Mark Out of Stock Items",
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
                      SizedBox(height: 20),
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                "Item",
                                style: poppinsMedium.copyWith(
                                  color: Colors.grey[600],
                                  fontSize: Dimensions.fontSizeSmall,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Text(
                                  "Qty",
                                  style: poppinsMedium.copyWith(
                                    color: Colors.grey[600],
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Text(
                                  "Price",
                                  style: poppinsMedium.copyWith(
                                    color: Colors.grey[600],
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 40),
                          ],
                        ),
                      ),
                      ...orderItems.map((item) => _buildItemRow(item)),
                      SizedBox(height: 20),
                      Text(
                        "Add Your Comments",
                        style: poppinsRegular.copyWith(
                          color: Colors.grey[400],
                          fontSize: Dimensions.fontSizeDefault,
                        ),
                      ),
                      SizedBox(height: 8),
                      Container(
                        height: 80,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius:
                              BorderRadius.circular(Dimensions.RADIUS_SMALL),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: TextField(
                          controller: commentsController,
                          maxLines: null,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Optional comments...",
                            hintStyle: poppinsRegular.copyWith(
                              color: Colors.grey[400],
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                          style: poppinsRegular.copyWith(
                            fontSize: Dimensions.fontSizeDefault,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: OutlinedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                      color: Color(0xFFFB6C6C)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    color: Color(0xFFFB6C6C),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context); // Close the dialog
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(18)),
                                    ),
                                    builder: (context) =>
                                        ReplacingItemsBottomSheet(
                                      heights:
                                          MediaQuery.of(context).size.height *
                                              0.62,
                                      orderItems: widget.orderItems,
                                    ),
                                  );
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
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Center(
                        child: Text(
                          "Selected items will be marked as out of stock.",
                          style: poppinsRegular.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Theme.of(context).hintColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: true,
                        ),
                      ),
                      Spacer(),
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

  Widget _buildItemRow(OrderItem item) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              item.name,
              style: poppinsRegular.copyWith(
                color: Colors.black87,
                fontSize: Dimensions.fontSizeDefault,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                item.quantity,
                style: poppinsRegular.copyWith(
                  color: Colors.black87,
                  fontSize: Dimensions.fontSizeDefault,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                item.price,
                style: poppinsRegular.copyWith(
                  color: Colors.black87,
                  fontSize: Dimensions.fontSizeDefault,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                item.isSelected = !item.isSelected;
              });
            },
            child: Container(
              width: 20,
              height: 20,
              margin: EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: item.isSelected ? Colors.green : Colors.grey[400]!,
                  width: 2,
                ),
                color: item.isSelected ? Colors.green : Colors.transparent,
              ),
              child: item.isSelected
                  ? Icon(
                      Icons.check,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  void _handleSubmit() {
    List<OrderItem> selectedItems =
        orderItems.where((item) => item.isSelected).toList();

    if (selectedItems.isNotEmpty) {
      String comments = commentsController.text.trim();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Success"),
          content: Text(
              "${selectedItems.length} item(s) marked as out of stock.\nComments: $comments"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(selectedItems);
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Please select at least one item to mark as out of stock."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    commentsController.dispose();
    super.dispose();
  }
}
