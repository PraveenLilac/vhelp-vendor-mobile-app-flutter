import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';

class RestProfileScreen extends StatelessWidget {
  RestProfileScreen({super.key});

  final String screenKey = "rest-profile-screen";

  final List<Map<String, String>> dummyProfileItems = [
    {"icon": Images.profile, "text": "My Details"},
    {"icon": Images.kyc, "text": "KYC"},
    {"icon": Images.history, "text": "Order History"},
    {"icon": Images.transaction, "text": "Transactions"},
    {"icon": Images.faq, "text": "FAQ"},
    {"icon": Images.stats, "text": "Statistics"},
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Restaurant XYZ",
                              style: poppinsBold.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeExtraLarge)),
                          Text("ID: RST123456",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeSmall)),
                        ],
                      ),
                      Image.asset(
                        Images.restaurantLogo,
                        height: 60,
                        width: 60,
                      ),
                    ],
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
                          onTap: () {
                            print("Logout tapped");
                            // Add real logout logic here if needed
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
                          print(
                              "Tapped on ${dummyProfileItems[index]['text']}");
                          // Add navigation logic here if needed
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
