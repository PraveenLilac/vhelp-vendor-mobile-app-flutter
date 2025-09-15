import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final String greeting;
  final String userName;

  const AppBarWidget({
    Key? key,
    required this.scaffoldKey,
    this.greeting = "Good Morning",
    this.userName = "Jobin",
    required String title,
  }) : super(key: key);

  final String screenKey = "home-screen";

  @override
  Widget build(BuildContext context) {
    return EntryAnimation(
      screenKey: screenKey,
      delay: const Duration(milliseconds: 100),
      child: AppBar(
        surfaceTintColor: Theme.of(context).cardColor,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                print("Menu Tapped");
                // Fixed logic: Close drawer if open, otherwise open it
                if (scaffoldKey.currentState?.isDrawerOpen ?? false) {
                  scaffoldKey.currentState?.closeDrawer(); // Close the drawer
                } else {
                  scaffoldKey.currentState?.openDrawer(); // Open the drawer
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(1, 1),
                      blurRadius: 1.5,
                      spreadRadius: 1.5,
                    ),
                  ],
                ),
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.all(12),
                child: SvgPicture.asset(Images.menu),
              ),
            ),
            SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  greeting,
                  style: poppinsMedium.copyWith(
                    color: const Color(0xff001942),
                    fontSize: Dimensions.fontSizeExtraLarge,
                  ),
                ),
                Text(
                  userName,
                  style: poppinsBold.copyWith(
                    color: const Color(0xff001942),
                    fontSize: 22,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          GestureDetector(
            onTap: () {
              // Get.toNamed(RouteHelper.notification, arguments: {"back": true});
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 4, color: Colors.white),
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xff017671), Color(0xff009870)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(1, 1),
                    blurRadius: 1.5,
                    spreadRadius: 1.5,
                  ),
                ],
              ),
              margin: const EdgeInsets.all(3),
              padding: const EdgeInsets.all(9),
              child: SvgPicture.asset(Images.notification),
            ),
          ),
          SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
