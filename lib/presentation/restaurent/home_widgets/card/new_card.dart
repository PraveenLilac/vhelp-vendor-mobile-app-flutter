import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_notification_model.dart' as notification_models;

class NewCard extends StatefulWidget {
  const NewCard({
    super.key,
    required this.notification,
    required this.isExpanded,
    this.onAccept,
    this.onOutOfStock,
  });

  final notification_models.VendorOrderNotificationModel notification;
  final bool isExpanded;
  final VoidCallback? onAccept;
  final VoidCallback? onOutOfStock;

  @override
  State<NewCard> createState() => _NewCardState();
}

class _NewCardState extends State<NewCard> {
  int timerMinutes = 30;

  void incrementTimer() {
    setState(() {
      timerMinutes += 5;
    });
  }

  void decrementTimer() {
    setState(() {
      if (timerMinutes > 5) {
        timerMinutes -= 5;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final notification = widget.notification;
    final orderInfo = notification.orderInfo;
    final orderable = orderInfo?.orderable;
    final user = orderable?.user;
    final isExpanded = widget.isExpanded;
    final onAccept = widget.onAccept;
    final onOutOfStock = widget.onOutOfStock;
    
    // Format time from created date
    final timeString = notification.createdAt != null 
        ? DateFormat('hh:mm a').format(notification.createdAt!)
        : 'N/A';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              user?.name ?? 'Unknown Customer',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                if (isExpanded && user?.mobile != null)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.call,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                const SizedBox(width: 8),
                Text(
                  timeString,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          notification.orderNumber ?? 'N/A',
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),

        AnimatedCrossFade(
          firstChild: const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Accept',
                style: TextStyle(
                  color: AppColors.anotherGreen,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          secondChild: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // Delivery Address Section
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    Images.locationpng,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Delivery Address',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          orderable?.shippingAddress ?? 'Address not provided',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Items Section
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      'Item',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      'Qty',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      'Price',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Order Items
              ...(_buildOrderItems()),

              const SizedBox(height: 16),

              // Instructions
              if (orderable?.cookingInstruction != null || orderable?.deliveryInstruction != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Instructions',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (orderable?.cookingInstruction != null)
                      Text(
                        'Cooking: ${orderable!.cookingInstruction}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    if (orderable?.deliveryInstruction != null)
                      Text(
                        'Delivery: ${orderable!.deliveryInstruction}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    const SizedBox(height: 16),
                  ],
                ),

              // Time selector
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: decrementTimer,
                      padding: EdgeInsets.zero,
                      iconSize: 20,
                      icon: Icon(Icons.remove, color: Colors.red),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      '${timerMinutes}Min',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: incrementTimer,
                      padding: EdgeInsets.zero,
                      iconSize: 20,
                      icon: Icon(Icons.add, color: Colors.red),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: onOutOfStock,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          foregroundColor:
                              Colors.red, // Ensures text/icon color
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Out of Stock',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: onAccept,
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all(AppColors.lightGreen),
                          foregroundColor:
                              MaterialStateProperty.all(Colors.white),
                          shape: MaterialStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          padding: MaterialStateProperty.all(
                            const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                        child: const Text(
                          'Accept',
                          style: TextStyle(
                            fontSize: 14,
                            color:
                                Colors.white, // Ensures text color stays white
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          crossFadeState:
              isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
        ),
      ],
    );
  }

  List<Widget> _buildOrderItems() {
    List<Widget> items = [];

    // Get actual order items from the notification
    final orderItems = widget.notification.orderInfo?.orderable?.orderItems ?? [];

    if (orderItems.isEmpty) {
      items.add(
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 4),
          child: Text(
            'No items found',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      );
      return items;
    }

    for (var item in orderItems) {
      items.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  item.productHead?.name ?? 'Unknown Item',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  'x${item.qty ?? 1}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  '₹${item.totalPayable ?? '0'}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return items;
  }
}
