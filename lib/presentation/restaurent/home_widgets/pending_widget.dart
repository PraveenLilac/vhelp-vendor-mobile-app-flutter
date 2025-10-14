import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/preparing_card.dart';

class PendingWidget extends StatefulWidget {
  final ScrollController scrollController;
  final ScrollPhysics scrollPhysics;

  const PendingWidget({
    super.key,
    required this.scrollController,
    required this.scrollPhysics,
  });

  @override
  State<PendingWidget> createState() => _PendingWidgetState();
}

class _PendingWidgetState extends State<PendingWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeDataBloc, HomeDataState>(
      builder: (context, state) {
        if (state.vendorMyOrdersStatus == VendorMyOrdersStatus.loading) {
          return _buildShimmerLoading();
        }

        if (state.vendorMyOrdersStatus == VendorMyOrdersStatus.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${state.errorMessage ?? "Unknown error"}',
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // API call is handled by tab click in rest_homepage.dart
                    // Just refresh the current state
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final pendingOrders = state.vendorMyOrders;

        if (pendingOrders.isEmpty) {
          return const Center(
            child: Text(
              'No pending orders available',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          controller: widget.scrollController,
          physics: widget.scrollPhysics,
          itemCount: pendingOrders.length,
          itemBuilder: (context, index) {
            final order = pendingOrders[index];
            return BookingCard(
              order: order,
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
      itemCount: 3, // Show 3 shimmer cards
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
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
                  const SizedBox(height: 8),
                  // Order number shimmer
                  Container(
                    width: 100,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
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
