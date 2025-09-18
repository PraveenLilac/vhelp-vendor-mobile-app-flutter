import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/employee_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/active_profile.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/staff_profile_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/staff_profile_head.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

class StaffProfileScreen extends StatelessWidget {
  final DummyStaff staffdetails;

  const StaffProfileScreen({
    super.key,
    required this.staffdetails,
  });

  final String screenKey = "staff-profile-screen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Staff Profile",
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          children: [
            EntryAnimation(
              screenKey: screenKey,
              delay: const Duration(milliseconds: 100),
              child: Stack(
                children: [
                  StaffProfileHead(staffdetails: staffdetails),
                  Positioned(
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // TODO: Handle edit tap
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.black26,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(5),
                        child: Icon(
                          Icons.edit_outlined,
                          color: Theme.of(context).cardColor,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
            EntryAnimation(
              screenKey: screenKey,
              delay: const Duration(milliseconds: 200),
              child: ActiveProfile(staffdetails: staffdetails),
            ),
            SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
            StaffProfileDetails(staffdetails: staffdetails),
          ],
        ),
      ),
    );
  }
}
