import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_response.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';

class BookingCard extends StatefulWidget {
  final VendorOrderListResponse order;

  const BookingCard({
    super.key,
    required this.order,
  });

  @override
  State<BookingCard> createState() => _BookingCardState();
}

class _BookingCardState extends State<BookingCard> {
  bool isExpanded = false;

  void toggleCard() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final orderable = order.orderable;
    final user = orderable?.user;
    final orderItems = orderable?.orderItems ?? [];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 3,
      child: Column(
        children: [
          GestureDetector(
            onTap: toggleCard,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left section: Name and ID + Message button
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? 'Unknown Customer',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            "ID: ${order.orderNumber ?? 'N/A'}",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.anotherGreen),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "Message",
                              style: TextStyle(color: AppColors.anotherGreen),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Right section: Time and Expand icon
                  Column(
                    children: [
                      Text(
                        order.createdAt != null
                            ? DateFormat('hh:mm a').format(order.createdAt!)
                            : 'N/A',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 6),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey[600],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.local_shipping, color: AppColors.anotherGreen),
                      SizedBox(width: 8),
                      Text(
                        "Delivery Address",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    orderable?.shippingAddress ?? 'Address not provided',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 12),
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(3),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(1),
                    },
                    children: [
                      TableRow(
                        children: [
                          Text('Item',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600])),
                          Text('Qty',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600])),
                          Text('Price',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600])),
                        ],
                      ),
                      ...orderItems.map(
                        (item) {
                          final name = item.productHead?.name ??
                              item.productVariant?.name ??
                              'Unknown Item';
                          final qty = 'x${item.qty ?? 1}';
                          final price =
                              '₹${item.totalPayable ?? item.totalSalePrice ?? '0'}';
                          return TableRow(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Text(name),
                              ),
                              Text(qty),
                              Text(price),
                            ],
                          );
                        },
                      ).toList(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Instructions",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    orderable?.cookingInstruction?.toString() ??
                        orderable?.deliveryInstruction?.toString() ??
                        'No special instructions',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 12),
                  BlocConsumer<HomeDataBloc, HomeDataState>(
                    listener: (context, state) {
                      // Success
                      if (state.finishOrderStatus ==
                          FinishOrderStatus.success) {
                        showCustomSnackBar(
                          context: context,
                          text: state.finishOrderMessage ??
                              'Order moved successfully',
                          isError: false,
                        );

                        context.read<HomeDataBloc>().add(
                              const HomeDataEvent.getVendorMyOrders(
                                  status: 'pending'),
                            );

                        context.read<HomeBlocBloc>().add(
                              HomeBlocEvent.changeTabIndex(2),
                            );
                      }

                      if (state.finishOrderStatus == FinishOrderStatus.error) {
                        showCustomSnackBar(
                          context: context,
                          text:
                              state.errorMessageOrder ?? 'Something went wrong',
                          isError: true,
                        );
                      }
                    },
                    builder: (context, state) {
                      final isLoading =
                          state.finishOrderStatus == FinishOrderStatus.loading;

                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (order.orderNumber == null ||
                                      order.orderNumber!.isEmpty) {
                                    showCustomSnackBar(
                                      context: context,
                                      text: 'Order number is missing',
                                      isError: true,
                                    );
                                    return;
                                  }

                                  context.read<HomeDataBloc>().add(
                                        HomeDataEvent.finishVendorOrder(
                                          orderNumber: order.orderNumber!,
                                          workEndTime:
                                              DateTime.now().toString(),
                                        ),
                                      );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.anotherGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 0),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'Move to Ready',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
          ),
        ],
      ),
    );
  }
}
