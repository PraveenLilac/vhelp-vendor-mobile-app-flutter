import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';

class NewCard extends StatefulWidget {
  const NewCard({
    super.key,
    required this.booking,
    required this.isExpanded,
    this.onAccept,
    this.onOutOfStock,
  });

  final Map<String, dynamic> booking;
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
    final booking = widget.booking;
    final isExpanded = widget.isExpanded;
    final onAccept = widget.onAccept;
    final onOutOfStock = widget.onOutOfStock;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              booking['name']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Row(
              children: [
                if (isExpanded && booking['phone'] != null)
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
                  booking['time']!,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          booking['orderNumber']!,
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
                  Icon(
                    Icons.location_on,
                    color: Colors.green,
                    size: 16,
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
                          booking['address'] ?? 'Address not provided',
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
              if (booking['instructions'] != null)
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
                    Text(
                      booking['instructions'],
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
                  IconButton(
                    onPressed: decrementTimer,
                    icon: Icon(Icons.remove, color: Colors.red),
                  ),
                  Text(
                    '$timerMinutes Min',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  IconButton(
                    onPressed: incrementTimer,
                    icon: Icon(Icons.add, color: Colors.red),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48, // Set a fixed height for both buttons
                      child: OutlinedButton(
                        onPressed: onOutOfStock,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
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
                      height:
                          48, // Set the same fixed height for the Accept button
                      child: ElevatedButton(
                        onPressed: onAccept,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Accept',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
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

    // Sample items - replace with actual data from booking
    final orderItems = widget.booking['items'] as List<Map<String, dynamic>>? ??
        [
          {'name': 'Classic Burger', 'quantity': 'x4', 'price': '480'},
          {'name': 'Fried Chicken', 'quantity': 'x1', 'price': '250'},
        ];

    for (var item in orderItems) {
      items.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  item['name'],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  item['quantity'],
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
                  item['price'],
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
