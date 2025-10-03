// Dummy drawer content list
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/serveice/get_device_id.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/drawer_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/employee_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/reviews.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/rest_history.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/web_view_inner_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/splash/splash_screen.dart';

final List<Map<String, dynamic>> drawerContent = [
  {
    "icon": Images.deliveryPartner,
    "text": "Employees",
    "page": () => EmployeeScreen() // Replace with actual page
  },
  {
    "icon": Images.faq,
    "text": "FAQ",
    "page": () => WebViewScreen(
          title: "FAQ",
          url: "https://vhelpdaily.com/faq?is_from_mobile_app=1",
        ) // Replace with actual page
  },
  {
    "icon": Images.terms,
    "text": "Terms & Conditions",
    "page": () => WebViewScreen(
          title: "Terms & Conditions",
          url:
              "https://vhelpdaily.com/terms-and-conditions?is_from_mobile_app=1",
        ) // Replace with actual page
  },
  {
    "icon": Images.privacy,
    "text": "Privacy Policy",
    "page": () => WebViewScreen(
          title: "Privacy Policy",
          url: "https://vhelpdaily.com/privacy-policy?is_from_mobile_app=1",
        ) // Replace with actual page
  },
  {
    "icon": Images.drawer6,
    "text": "About Us",
    "page": () => WebViewScreen(
          title: "About Us",
          url: "https://vhelpdaily.com/about-us?is_from_mobile_app=1",
        ) // Replace with actual page
  },
  {
    "icon": Images.history,
    "text": "History",
    "page": () => RestHistoryScreen() // Replace with actual page
  },
  {
    "icon": Images.stars,
    "text": "Reviews",
    "page": () => ReviewsScreen() // Replace with actual page
  },
];

class DrawerScreen extends StatelessWidget {
  DrawerScreen({
    Key? key,
  }) : super(key: key);

  final String screenKey = "drawer-screen";

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Drawer(
      width: width / 1.3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EntryAnimation(
                  screenKey: screenKey,
                  delay: Duration(milliseconds: 100),
                  child: BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      final v = state.loggedVendorDetails;
                      final logoUrl = v?.logoUrl ?? '';
                      final name = v?.vendorName ?? '-';
                      final email = v?.email ?? '-';
                      return Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: logoUrl.isNotEmpty
                                ? Image.network(
                                    logoUrl,
                                    height: 60,
                                    width: 60,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      Images.emptyVendor,
                                      height: 60,
                                      width: 60,
                                    ),
                                  )
                                : Image.asset(
                                    Images.emptyVendor,
                                    height: 60,
                                    width: 60,
                                  ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: poppinsBold.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeExtraLarge),
                                ),
                                Text(
                                  email,
                                  style: poppinsRegular.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeSmall),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: drawerContent.length + 1,
                  itemBuilder: (context, index) {
                    if (index == drawerContent.length) {
                      return EntryAnimation(
                        screenKey: screenKey,
                        delay:
                            Duration(milliseconds: 200 + (index * 100) + 100),
                        child: ListTile(
                          onTap: () async {
                            final id = await getDeviceId();
                            context
                                .read<ProfileBloc>()
                                .add(ProfileEvent.logout(deviceId: id!));
                            CustomNavigator.navigate(const SplashScreen());
                          },
                          contentPadding: EdgeInsets.only(
                              right: Dimensions.PADDING_SIZE_SMALL),
                          leading: SvgPicture.asset(Images.logout),
                          title: Text("Logout",
                              style: poppinsRegular.copyWith(
                                  color: Color(0xffFF6060),
                                  fontSize: Dimensions.fontSizeDefault)),
                        ),
                      );
                    }

                    return EntryAnimation(
                      screenKey: screenKey,
                      delay: Duration(milliseconds: 200 + (index * 100)),
                      child: ListTile(
                        onTap: () {
                          CustomNavigator.navigate(
                              drawerContent[index]['page']());

                          print("Tapped: ${drawerContent[index]['text']}");
                          print("Tapped: ${drawerContent[index]['page']}");
                          // Navigator.pop(context);
                        },
                        contentPadding: EdgeInsets.only(
                            right: Dimensions.PADDING_SIZE_SMALL),
                        leading: SvgPicture.asset(
                          drawerContent[index]['icon'],
                          height: 24,
                          width: 24,
                          placeholderBuilder: (_) =>
                              Icon(Icons.circle, size: 24),
                        ),
                        title: Text(drawerContent[index]['text'],
                            style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeDefault)),
                        trailing: SvgPicture.asset(Images.arrowangle),
                      ),
                    );
                  },
                ),
                Gap(100),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade200,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.support_agent),
                      SizedBox(width: 8),
                      Text("Support Center",
                          style: poppinsRegular.copyWith(
                              fontSize: Dimensions.fontSizeDefault)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
