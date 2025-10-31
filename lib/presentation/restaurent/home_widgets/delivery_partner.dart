import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';

class AssignDeliveryPartnerPage extends StatefulWidget {
  final String orderNumber;
  const AssignDeliveryPartnerPage({Key? key, required this.orderNumber})
      : super(key: key);

  @override
  State<AssignDeliveryPartnerPage> createState() =>
      _AssignDeliveryPartnerPageState();
}

class _AssignDeliveryPartnerPageState extends State<AssignDeliveryPartnerPage> {
  final TextEditingController searchController = TextEditingController();

  // Track selected partners
  Set<String> selectedPartners = {};

  @override
  void initState() {
    super.initState();
    // Fetch delivery partners when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeDataBloc>().add(
            const HomeDataEvent.getDeliveryPartners(),
          );
    });
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Row(
              children: [
                // Avatar placeholder
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 12),
                // Name and details placeholder
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 120,
                        height: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 80,
                        height: 12,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
                // Status placeholder
                Container(
                  width: 80,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(width: 8),
                // Checkbox placeholder
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Assign Delivery Partner",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Staff",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 8),

                  // Delivery Partners Section
                  BlocBuilder<HomeDataBloc, HomeDataState>(
                    builder: (context, state) {
                      // Loading state
                      if (state.deliveryPartnerStatus ==
                          DeliveryPartnerStatus.loading) {
                        return _buildShimmerLoading();
                      }

                      // Error state
                      if (state.deliveryPartnerStatus ==
                          DeliveryPartnerStatus.error) {
                        return Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(32),
                          child: Center(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Failed to load delivery partners',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: () {
                                    context.read<HomeDataBloc>().add(
                                          const HomeDataEvent
                                              .getDeliveryPartners(),
                                        );
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      // Success state with data
                      final deliveryPartners = state.deliveryPartners;

                      if (deliveryPartners.isEmpty) {
                        return Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(32),
                          child: Center(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.delivery_dining,
                                  size: 48,
                                  color: Colors.grey,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No delivery partners available',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Please add delivery partners to assign orders',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[500],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      // Sort and filter partners by type
                      final collabPartners = deliveryPartners
                          .where((partner) =>
                              partner.deliveryPartnerType ==
                              'Collab delivery partners')
                          .toList();

                      final vendorPartners = deliveryPartners
                          .where((partner) =>
                              partner.deliveryPartnerType ==
                              'Vendor delivery partners')
                          .toList();

                      return Column(
                        children: [
                          // Collab delivery partners section (first)
                          if (collabPartners.isNotEmpty) ...[
                            Container(
                              width: double.infinity,
                              color: Colors.grey[100],
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              child: const Text(
                                "Collab Delivery Partners",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            _buildPartnersList(collabPartners,
                                showTitle: false),
                          ],

                          // Vendor delivery partners section (second)
                          if (vendorPartners.isNotEmpty) ...[
                            Container(
                              width: double.infinity,
                              color: Colors.grey[100],
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              child: const Text(
                                "Vendor Delivery Partners",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            _buildPartnersList(vendorPartners,
                                showTitle: false),
                          ],
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: selectedPartners.isNotEmpty
                  ? () {
                      final firstId = int.tryParse(selectedPartners.first);
                      if (firstId != null) {
                        context.read<HomeDataBloc>().add(
                              HomeDataEvent.assignDeliveryPartner(
                                orderNumber: widget.orderNumber,
                                deliveryPartnerId: firstId,
                              ),
                            );
                      }
                      Navigator.pop(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedPartners.isNotEmpty
                    ? AppColors.lightGreen
                    : Colors.grey[300],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                selectedPartners.isNotEmpty
                    ? "Assign Delivery Partner (${selectedPartners.length})"
                    : "Assign Delivery Partner",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPartnersList(List<DeliveryPartnerModel> partners,
      {bool showTitle = true}) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: partners.length,
        separatorBuilder: (context, index) =>
            Divider(height: 1, color: Colors.grey[200]),
        itemBuilder: (context, index) {
          final partner = partners[index];
          return _buildPartnerTile(partner);
        },
      ),
    );
  }

  Widget _buildPartnerTile(DeliveryPartnerModel partner) {
    final status = _getPartnerStatus(partner);
    Color statusColor = _getStatusColor(status);
    Color statusBgColor = _getStatusBackgroundColor(status);
    bool isSelected = selectedPartners.contains(partner.id.toString());
    bool isSelectable = status == "Available";

    return InkWell(
      onTap: isSelectable
          ? () {
              setState(() {
                if (isSelected) {
                  selectedPartners.remove(partner.id.toString());
                } else {
                  selectedPartners.add(partner.id.toString());
                }
              });
            }
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: isSelected
            ? AppColors.lightGreen.withOpacity(0.05)
            : Colors.transparent,
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.lightGreen,
              backgroundImage:
                  partner.imageUrl != null && partner.imageUrl!.isNotEmpty
                      ? NetworkImage(partner.imageUrl!)
                      : null,
              child: partner.imageUrl == null || partner.imageUrl!.isEmpty
                  ? Text(
                      partner.name?.isNotEmpty == true
                          ? partner.name!.substring(0, 1).toUpperCase()
                          : 'D',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    )
                  : null,
            ),

            const SizedBox(width: 12),

            // Name and details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    partner.name ?? 'Unknown Partner',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    partner.mobile ?? 'No contact',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),

            // Status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: statusColor,
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Checkbox (only for available partners) - Right side
            if (isSelectable)
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(4), // Square with rounded corners
                  border: Border.all(
                    color:
                        isSelected ? AppColors.lightGreen : Colors.grey[400]!,
                    width: 2,
                  ),
                  color: isSelected ? AppColors.lightGreen : Colors.transparent,
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check,
                        size: 14,
                        color: Colors.white,
                      )
                    : null,
              )
            else
              const SizedBox(width: 20), // Space for alignment when no checkbox
          ],
        ),
      ),
    );
  }

  String _getPartnerStatus(DeliveryPartnerModel partner) {
    // Map API status to display status
    final availableStatus = partner.availableStatus?.toLowerCase();
    final status = partner.status?.toLowerCase();

    if (availableStatus == 'available' && status == 'active') {
      return 'Available';
    } else if (availableStatus == 'busy') {
      return 'On Delivery';
    } else if (availableStatus == 'not available' || status == 'inactive') {
      return 'Not Available';
    } else {
      return 'Not Available'; // Default fallback
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Available":
        return Colors.green;
      case "On Delivery":
        return Colors.blue;
      case "Not Available":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status) {
      case "Available":
        return Colors.green.withOpacity(0.1);
      case "On Delivery":
        return Colors.blue.withOpacity(0.1);
      case "Not Available":
        return Colors.red.withOpacity(0.1);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
