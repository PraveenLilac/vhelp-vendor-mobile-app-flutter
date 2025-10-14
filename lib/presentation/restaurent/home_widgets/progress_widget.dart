import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/ready_card.dart';

class ProgressWidget extends StatefulWidget {
  final ScrollController scrollController;
  final ScrollPhysics scrollPhysics;

  const ProgressWidget({
    super.key,
    required this.scrollController,
    required this.scrollPhysics,
  });

  @override
  State<ProgressWidget> createState() => _ProgressWidgetState();
}

class _ProgressWidgetState extends State<ProgressWidget> {
  @override
  void initState() {
    super.initState();
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      controller: widget.scrollController,
      physics: widget.scrollPhysics,
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 120,
                        height: 16,
                        color: Colors.white,
                      ),
                      Container(
                        width: 60,
                        height: 16,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 50,
                        height: 14,
                        color: Colors.white,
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeDataBloc, HomeDataState>(
      builder: (context, state) {
        // Loading state
        if (state.vendorMyOrdersStatus == VendorMyOrdersStatus.loading) {
          return _buildShimmerLoading();
        }

        // Error state
        if (state.vendorMyOrdersStatus == VendorMyOrdersStatus.error) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  'Failed to load ready orders',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeDataBloc>().add(
                          const HomeDataEvent.getVendorMyOrders(
                              status: 'ready'),
                        );
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        // Success state with data
        final readyOrders = state.vendorMyOrders;

        if (readyOrders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.check_circle_outline,
                  size: 64,
                  color: Colors.grey,
                ),
                const SizedBox(height: 16),
                Text(
                  'No ready orders',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Orders that are ready for delivery will appear here',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<HomeDataBloc>().add(
                  const HomeDataEvent.getVendorMyOrders(status: 'ready'),
                );
          },
          child: ListView.builder(
            controller: widget.scrollController,
            physics: widget.scrollPhysics,
            itemCount: readyOrders.length,
            itemBuilder: (context, index) {
              return ReadyCard(
                key: ValueKey(readyOrders[index].orderNumber),
                order: readyOrders[index],
              );
            },
          ),
        );
      },
    );
  }
}
