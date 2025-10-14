import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dropdown_alert/alert_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/staff_profile_screen.dart';

class EmpCard extends StatelessWidget {
  final List<DeliveryPartnerModel>? staff;
  final VoidCallBack? onRefresh;
  EmpCard({super.key, this.staff, this.onRefresh});
  // final statuses = ["Available", "On Working", "Not Available", "Inactive"];
  // final statusColors = [
  //   Color(0xff3F9034),
  //   Color(0xff09669F),
  //   Color(0xffFF6060),
  //   Color(0xff6B7A85)
  // ];
  final statusColors = {
    "active": const Color(0xff3F9034), // Green
    "inactive": const Color(0xff6B7A85), // Grey
    "busy": const Color(0xff09669F), // Blue
    "not available": const Color(0xffFF6060), // Red
  };
  Color getColorForStatus(String? status) {
    final normalizedStatus = status?.toLowerCase();
    return statusColors[normalizedStatus] ?? statusColors["inactive"]!;
  }

  final String screenKey = "employee-screen";
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: staff?.length ?? 0,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        final staffList = staff?[index];
        final color = getColorForStatus(staffList?.availableStatus);
        return EntryAnimation(
          screenKey: screenKey,
          delay: Duration(milliseconds: index * 100),
          child: GestureDetector(
            onTap: () {
              CustomNavigator.navigate(
                  StaffProfileScreen(staffdetails: staffList!));
              // Get.toNamed(RouteHelper.staffprofile,
              //         arguments: {'staff': staffList})!
              //     .then(
              //   (value) {
              //     if (onRefresh != null) {
              //       onRefresh!();
              //     }
              //   },
              // );
            },
            child: Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // FastCacheImage(
                                //   imageUrl: staffList?.imageUrl ?? "",
                                //   height: Get.width / 5,
                                //   width: Get.width / 5,
                                // ),
                                CircleAvatar(
                                  radius: MediaQuery.of(context).size.width /
                                      14, // Half of image height/width
                                  backgroundImage: staffList?.imageUrl != null && staffList!.imageUrl!.isNotEmpty
                                      ? CachedNetworkImageProvider(staffList!.imageUrl!)
                                      : null,
                                  backgroundColor: Colors.grey[200],
                                  child: staffList?.imageUrl == null || staffList!.imageUrl!.isEmpty
                                      ? Text(
                                          staffList?.name?.isNotEmpty == true
                                              ? staffList!.name!.substring(0, 1).toUpperCase()
                                              : 'E',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                          ),
                                        )
                                      : null,
                                ),

                                SizedBox(
                                  width: Dimensions.PADDING_SIZE_DEFAULT,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 125,
                                      child: Text(
                                          staffList?.name ?? "Staff name",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: poppinsBold.copyWith(
                                              color:
                                                  Theme.of(context).shadowColor,
                                              fontSize:
                                                  Dimensions.fontSizeLarge)),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8FA),
                                          borderRadius:
                                              BorderRadius.circular(2)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 2),
                                      child: Text(
                                          staffList?.deliveryPartnerCode ?? "Staff code",
                                          style: poppinsRegular.copyWith(
                                              color:
                                                  Theme.of(context).hintColor,
                                              fontSize: Dimensions
                                                  .fontSizeExtraSmall)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(4)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 3),
                              child: Center(
                                child: Text(
                                    staffList?.availableStatus?.toUpperCase() ??
                                        "UNKNOWN",
                                    style: poppinsRegular.copyWith(
                                      color: Theme.of(context).cardColor,
                                      fontSize: Dimensions.fontSizeSmall,
                                    )),
                              ),
                            )
                          ],
                        ),
                        // SizedBox(
                        //   height: Dimensions.PADDING_SIZE_DEFAULT,
                        // ),
                        Container(
                            decoration: BoxDecoration(
                                color: const Color(0xffF8F8FA),
                                borderRadius: BorderRadius.circular(4)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 3),
                            child: staffList?.cityId != null
                                ? Text(
                                    "City ID: ${staffList?.cityId ?? ""}",
                                    style: poppinsRegular.copyWith(
                                      color: Theme.of(context).hintColor,
                                      fontSize: Dimensions.fontSizeSmall,
                                    ),
                                  )
                                : const SizedBox.shrink())
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffFF6060),
                        borderRadius: BorderRadius.only(
                            bottomLeft:
                                Radius.circular(Dimensions.RADIUS_DEFAULT),
                            bottomRight:
                                Radius.circular(Dimensions.RADIUS_DEFAULT))),
                    height: 40.h,
                    child: Center(
                      child: Text(
                        "View Details",
                        style: poppinsRegular.copyWith(
                          color: Theme.of(context).cardColor,
                          fontSize: Dimensions.fontSizeDefault,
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
