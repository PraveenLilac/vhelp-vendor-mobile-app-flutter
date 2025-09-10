import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

class ServiceProviderScreen extends StatelessWidget {
  ServiceProviderScreen({super.key});

  final String screenKey = "service-provider-screen";

  final List<Map<String, String>> dummyServiceProvider = [
    {"heading": "Name", "text": "Restaurant XYZ"},
    {"heading": "ID", "text": "RST123456"},
    {"heading": "Category", "text": "Food & Beverages"},
    {"heading": "City", "text": "Mumbai"},
    {"heading": "Area", "text": "Andheri West"},
    {"heading": "Mobile Number", "text": "+91 9876543210"},
    {"heading": "Mail ID", "text": "xyz@example.com"},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Service Provider Details",
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            child: Column(
              children: [
                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: dummyServiceProvider.length,
                  itemBuilder: (context, index) {
                    return EntryAnimation(
                      screenKey: screenKey,
                      delay: Duration(milliseconds: index * 100),
                      child: Container(
                        margin: EdgeInsets.only(
                            bottom: Dimensions.PADDING_SIZE_DEFAULT),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dummyServiceProvider[index]['heading']!,
                              style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeDefault,
                              ),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            Container(
                              height: 55,
                              width: width,
                              decoration: BoxDecoration(
                                color: Color(0xffF8F8FA),
                                borderRadius: BorderRadius.circular(
                                    Dimensions.RADIUS_DEFAULT),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                dummyServiceProvider[index]['text']!,
                                style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
