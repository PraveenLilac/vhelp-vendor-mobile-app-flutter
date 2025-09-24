// widgets/maid_cancelled_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/history/history_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/cancelled_detail_screen.dart';

class MaidCancelledWidget extends StatelessWidget {
  const MaidCancelledWidget({super.key, required this.orderData});

  final List<MaidOrderModel> orderData;

  @override
  Widget build(BuildContext context) {
    return orderData.isEmpty
        ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const SizedBox(height: 110),
            Center(
              child: SvgPicture.asset(
                'assets/images/no_data.svg', // Replace with your no data image path
                height: 200,
              ),
            )
          ])
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: orderData.length,
            itemBuilder: (context, index) {
              final order = orderData[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 14.0),
                child: GestureDetector(
                  onTap: () {
                    // Navigate to cancelled order details
                    // Navigator.pushNamed(context, '/cancelled-order-details', arguments: order);
                    print(
                        'Navigate to cancelled order details: ${order.orderNumber}');
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: const Color(0xffF8F8FA),
                                ),
                                padding: const EdgeInsets.all(5),
                                child: Text(
                                  "Booking ID: ${order.orderNumber}",
                                  style: TextStyle(
                                    color: Theme.of(context).shadowColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Icon(
                                    Icons.person,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    order.customerName,
                                    style: TextStyle(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                order.address,
                                style: TextStyle(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Bill Amount",
                                    style: TextStyle(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "AED ${order.totalAmount.toStringAsFixed(0)}",
                                    style: const TextStyle(
                                      color: Color(0xffFF6060),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            CustomNavigator.navigate(
                                ChangedHistoryDetailsScreen());
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Color(0xffFF6060),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            height: 40,
                            child: Center(
                              child: Text(
                                "View Details",
                                style: TextStyle(
                                  color: Theme.of(context).cardColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
