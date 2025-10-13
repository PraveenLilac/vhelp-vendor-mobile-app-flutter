import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/product_varient_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/vendor_order_notification_model.dart'
    as notification_models;
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/new_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/accept_popup.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/issue_popup.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';

class NewWidget extends StatefulWidget {
  final ScrollController scrollController;
  final ScrollPhysics scrollPhysics;

  const NewWidget({
    super.key,
    required this.scrollController,
    required this.scrollPhysics,
  });

  @override
  State<NewWidget> createState() => _NewWidgetState();
}

class _NewWidgetState extends State<NewWidget> {
  List<bool> expandedCards = [];

  @override
  void initState() {
    super.initState();
    // Fetch vendor notifications on init
  }

  void toggleCard(int index) {
    setState(() {
      expandedCards[index] = !expandedCards[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeDataBloc, HomeDataState>(
      builder: (context, homeDataState) {
        if (homeDataState.status == HomeDataStatus.loading) {
          return _buildShimmerLoading();
        }

        if (homeDataState.status == HomeDataStatus.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${homeDataState.errorMessage ?? "Unknown error"}',
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeDataBloc>().add(
                          const HomeDataEvent.getVendorNotifications(
                              serviceCode: 'FOOD'),
                        );
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final notifications = homeDataState.vendorNotifications;

        if (notifications.isEmpty) {
          return const Center(
            child: Text(
              'No new orders available',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        // Update expanded cards list based on notifications count
        if (expandedCards.length != notifications.length) {
          expandedCards = List.generate(notifications.length, (index) => false);
        }

        return ListView.builder(
          controller: widget.scrollController,
          physics: widget.scrollPhysics,
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final notification = notifications[index];
            final isExpanded = expandedCards[index];

            return BlocBuilder<HomeBlocBloc, HomeBlocState>(
              builder: (context, homeBlocState) {
                return GestureDetector(
                  onTap: () => toggleCard(index),
                  child: Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: NewCard(
                        notification: notification,
                        isExpanded: isExpanded,
                        onAccept: () {
                          final bloc = context.read<HomeDataBloc>();

                          bloc.add(
                            HomeDataEvent.vendorAcceptOrRejectOrder(
                              orderNotificationId: notification.id!.toString(),
                              orderId: notification.orderNumber!,
                              action: "accept",
                            ),
                          );

                          bloc.stream.listen((state) {
                            if (state.acceptOrder == AcceptOrder.error) {
                              showCustomSnackBar(
                                context: context,
                                text: state.errorMessage!,
                                isError: true,
                              );
                            } else if (state.status == HomeDataStatus.success &&
                                state.acceptOrderResponse != null) {
                              context
                                  .read<HomeBlocBloc>()
                                  .add(const HomeBlocEvent.changeTabIndex(1));
                              showCustomSnackBar(
                                context: context,
                                text: state.acceptOrderResponse!.errormessage,
                                isError: false,
                              );
                            }
                          });
                        },
                        onOutOfStock: () {
                          final orderItems =
                              notification.orderInfo?.orderable?.orderItems ??
                                  [];
                          showDialog(
                            context: context,
                            builder: (context) => ConfirmationDialog(
                              initialSelectedIndex: homeBlocState.reason,
                              optionLabels: [
                                'Is it possible to replace an item in the food order?',
                                'Would you prefer give a refund for your purchase?',
                              ],
                              orderItems: orderItems
                                  .map((item) => OrderItem(
                                        name: item.productHead?.name ??
                                            item.productVariant?.name ??
                                            'Unknown Item',
                                        quantity: 'x${item.qty ?? 1}',
                                        price: item.totalPayable ??
                                            item.totalSalePrice ??
                                            '0',
                                      ))
                                  .toList(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      controller: widget.scrollController,
      physics: widget.scrollPhysics,
      itemCount: 5, // Show 5 shimmer cards
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row shimmer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 120,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Container(
                        width: 60,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Order number shimmer
                  Container(
                    width: 80,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Accept button shimmer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 50,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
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
