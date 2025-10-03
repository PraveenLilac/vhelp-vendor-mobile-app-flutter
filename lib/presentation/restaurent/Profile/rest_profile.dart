import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/kyc_detail.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/my_details.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/rest_history.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/statics_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/transaction.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/web_view_inner_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/splash/splash_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/device_id.dart';

class RestProfileScreen extends StatelessWidget {
  RestProfileScreen({super.key});

  final String screenKey = "rest-profile-screen";

  final List<Map<String, dynamic>> dummyProfileItems = [
    {
      "icon": Images.profile,
      "text": "My Details",
      "page": () => ServiceProviderScreen()
    },
    {"icon": Images.kyc, "text": "KYC", "page": () => KycDetailsScreen()},
    {
      "icon": Images.history,
      "text": "Order History",
      "page": () => RestHistoryScreen()
    },
    {
      "icon": Images.transaction,
      "text": "Transactions",
      "page": () => TransactionsScreen()
    },
    {
      "icon": Images.faq,
      "text": "FAQ",
      "page": () => WebViewScreen(
            title: "FAQ",
            url:
                "https://vhelpdaily.com/terms-and-conditions?is_from_mobile_app=1",
          )
    },
    {"icon": Images.stats, "text": "Statistics", "page": () => StatsPage()},
  ];

  @override
  Widget build(BuildContext context) {
    String dummyVersion = "1.0.0";

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Profile",
                    style: poppinsBold.copyWith(
                        color: Theme.of(context).shadowColor, fontSize: 32)),
                SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
                EntryAnimation(
                  screenKey: screenKey,
                  delay: Duration(milliseconds: 100),
                  child: BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      final vd = state.loggedVendorDetails;
                      final name = vd?.vendorName ?? '-';
                      final code = vd?.vendorCode ?? '-';
                      final logoUrl = vd?.logoUrl ?? '';
                      Widget avatar;
                      if (logoUrl.isNotEmpty) {
                        avatar = ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            logoUrl,
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              Images.emptyVendor,
                              height: 60,
                              width: 60,
                            ),
                          ),
                        );
                      } else {
                        avatar = Image.asset(
                          Images.emptyVendor,
                          height: 60,
                          width: 60,
                        );
                      }

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name,
                                  style: poppinsBold.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeExtraLarge)),
                              Text("ID: $code",
                                  style: poppinsRegular.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeSmall)),
                            ],
                          ),
                          avatar,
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
                  itemCount: dummyProfileItems.length + 1,
                  itemBuilder: (context, index) {
                    if (index == dummyProfileItems.length) {
                      return EntryAnimation(
                        screenKey: screenKey,
                        delay:
                            Duration(milliseconds: 200 + (index * 100) + 100),
                        child: ListTile(
                          onTap: () async {
                            final id = await getDeviceId();
                            context
                                .read<ProfileBloc>()
                                .add(ProfileEvent.logout(deviceId: id));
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
                              dummyProfileItems[index]['page']());
                          print(
                              "Tapped on ${dummyProfileItems[index]['text']}");
                        },
                        contentPadding: EdgeInsets.only(
                            right: Dimensions.PADDING_SIZE_SMALL),
                        leading:
                            SvgPicture.asset(dummyProfileItems[index]['icon']!),
                        title: Text(dummyProfileItems[index]['text']!,
                            style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeDefault)),
                        trailing: SvgPicture.asset(Images.arrowangle),
                      ),
                    );
                  },
                ),
                Gap(100),
                Center(
                  child: Text(
                    "Version : $dummyVersion",
                    textAlign: TextAlign.center,
                    style: poppinsRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall),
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
