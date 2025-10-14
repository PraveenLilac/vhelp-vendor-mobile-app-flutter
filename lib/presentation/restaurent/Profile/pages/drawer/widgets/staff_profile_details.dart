import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/staff_profile_model.dart';

class StaffProfileDetails extends StatelessWidget {
  final DeliveryPartnerModel? staffdetails;
  const StaffProfileDetails({super.key, this.staffdetails});
  final String screenKey = "staff-profile-screen";

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final staffProfileList = staffdetails != null
        ? [
            StaffProfileModel(
                heading: "Full Name",
                text: staffdetails?.name ?? "not available"),
            StaffProfileModel(
                heading: "Gender",
                text: staffdetails?.gender != null
                    ? staffdetails?.gender?.toLowerCase() == "male"
                        ? "Male"
                        : staffdetails?.gender?.toLowerCase() == "female"
                            ? "Female"
                            : staffdetails?.gender ?? "not available"
                    : "not available"),
            StaffProfileModel(
                heading: "Partner Code",
                text: staffdetails?.deliveryPartnerCode ?? "not available"),
            StaffProfileModel(
                heading: "Email", text: staffdetails?.email ?? "not available"),
            StaffProfileModel(
                heading: "Contact Number",
                text: staffdetails?.mobile ?? "not available"),
            StaffProfileModel(
                heading: "Date of Birth",
                text: staffdetails?.dob != null
                    ? DateFormat('yyyy-MM-dd').format(DateTime.parse(staffdetails!.dob.toString()))
                    : "not available"),
            StaffProfileModel(
                heading: "City ID",
                text: staffdetails?.cityId?.toString() ?? "not available"),
            StaffProfileModel(
                heading: "Available Status",
                text: staffdetails?.availableStatus ?? "not available"),
            StaffProfileModel(
                heading: "Partner Type",
                text: staffdetails?.deliveryPartnerType ?? "not available"),
            StaffProfileModel(
                heading: "Remarks",
                text: staffdetails?.remarks ?? "not available"),
          ]
        : [];
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(staffProfileList.length, (index) {
          final staffProfile = staffProfileList[index];
          return EntryAnimation(
            screenKey: screenKey,
            delay: Duration(milliseconds: 200 + (index * 100)),
            child: Container(
              padding:
                  EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_SMALL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    staffProfile.heading,
                    style: poppinsRegular.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeDefault,
                    ),
                  ),
                  SizedBox(
                    height: Dimensions.PADDING_SIZE_SMALL,
                  ),
                  Container(
                    height: 55,
                    width: width,
                    decoration: BoxDecoration(
                      color: const Color(0xffF8F8FA),
                      borderRadius:
                          BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          staffProfile.text ?? "",
                          style: poppinsRegular.copyWith(
                            color: Theme.of(context).shadowColor,
                            fontSize: Dimensions.fontSizeDefault,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Dimensions.PADDING_SIZE_SMALL,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
