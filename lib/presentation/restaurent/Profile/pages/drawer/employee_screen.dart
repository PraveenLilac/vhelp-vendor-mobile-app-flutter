import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:redacted/redacted.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/add_staff.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/staff_profile_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/emp_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';


class EmployeeScreen extends StatefulWidget {
  EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final String screenKey = "employee-screen";

  final statusColors = {
    "active": const Color(0xff3F9034), // Green
    "inactive": const Color(0xff6B7A85), // Grey
    "busy": const Color(0xff09669F), // Blue
    "not available": const Color(0xffFF6060), // Red
  };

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

  Color getColorForStatus(String? status) {
    final normalizedStatus = status?.toLowerCase();
    return statusColors[normalizedStatus] ?? statusColors["inactive"]!;
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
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
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Row(
              children: [
                // Avatar placeholder
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 16),
                // Content placeholder
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 150,
                        height: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 100,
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
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Employees",
      ),
      body: BlocBuilder<HomeDataBloc, HomeDataState>(
        builder: (context, state) {
          // Loading state
          if (state.deliveryPartnerStatus == DeliveryPartnerStatus.loading) {
            return SingleChildScrollView(
              child: _buildShimmerLoading(),
            );
          }

          // Error state
          if (state.deliveryPartnerStatus == DeliveryPartnerStatus.error) {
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
                    'Failed to load employees',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<HomeDataBloc>().add(
                            const HomeDataEvent.getDeliveryPartners(),
                          );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Success state with data
          final allDeliveryPartners = state.deliveryPartners;
          
          // Filter only Vendor delivery partners
          final vendorStaff = allDeliveryPartners.where(
            (partner) => partner.deliveryPartnerType == 'Vendor delivery partners'
          ).toList();

          if (vendorStaff.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(Images.noData, height: 180),
                  const SizedBox(height: 20),
                  const Text("No Employees Available"),
                  const SizedBox(height: 8),
                  Text(
                    "Add vendor delivery partners to see them here",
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
                    const HomeDataEvent.getDeliveryPartners(),
                  );
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
              child: ListView.builder(
                itemCount: vendorStaff.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  final partner = vendorStaff[index];
                  final color = getColorForStatus(partner.availableStatus);

                  return _buildEmployeeCard(partner, color);
                },
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        buttonText: "+ Add Staff",
        transparent: true,
        height: height * 0.063,
        margin: EdgeInsets.symmetric(
          horizontal: Dimensions.PADDING_SIZE_DEFAULT,
          vertical: Dimensions.PADDING_SIZE_DEFAULT,
        ),
        onPressed: () {
          CustomNavigator.navigate(AddStaffScreen());
          print("Add staff tapped");
          // Navigate to add staff screen
        },
        width: width,
        radius: 15,
        fontSize: Dimensions.fontSizeDefault,
      ),
    );
  }

  Widget _buildEmployeeCard(DeliveryPartnerModel partner, Color statusColor) {
    return GestureDetector(
      onTap: () {
        CustomNavigator.navigate(StaffProfileScreen(staffdetails: partner));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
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
        child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.lightGreen,
            backgroundImage: partner.imageUrl != null && partner.imageUrl!.isNotEmpty
                ? NetworkImage(partner.imageUrl!)
                : null,
            child: partner.imageUrl == null || partner.imageUrl!.isEmpty
                ? Text(
                    partner.name?.isNotEmpty == true
                        ? partner.name!.substring(0, 1).toUpperCase()
                        : 'E',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 16),
          // Employee details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  partner.name ?? 'Unknown Employee',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  partner.email ?? 'No email',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Code: ${partner.deliveryPartnerCode ?? 'N/A'}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mobile: ${partner.mobile ?? 'N/A'}',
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
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: statusColor, width: 1),
            ),
            child: Text(
              partner.availableStatus?.toUpperCase() ?? 'UNKNOWN',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
