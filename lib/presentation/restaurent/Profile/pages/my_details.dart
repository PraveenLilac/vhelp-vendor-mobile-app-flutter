import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';

class ServiceProviderScreen extends StatelessWidget {
  ServiceProviderScreen({super.key});

  final String screenKey = "service-provider-screen";

  List<Map<String, String>> buildRows(ProfileState state) {
    final v = state.loggedVendorDetails;
    String vv(String? s) => s == null || s.isEmpty ? '-' : s;
    String vi(int? n) => n == null ? '-' : n.toString();
    return [
      {"heading": "Name", "text": vv(v?.vendorName)},
      {"heading": "Vendor Code", "text": vv(v?.vendorCode)},
      {"heading": "Type", "text": vv(v?.type)},
      {"heading": "Category Id", "text": vi(v?.categoryId)},
      {"heading": "City Id", "text": vi(v?.cityId)},
      {"heading": "Area Id", "text": vi(v?.areaId)},
      {"heading": "Mobile Number", "text": vv(v?.regMobileNo)},
      {"heading": "Mail ID", "text": vv(v?.email)},
    ];
  }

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
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            final rows = buildRows(state);
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                child: Column(
                  children: [
                    ListView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: rows.length,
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
                                  rows[index]['heading']!,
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
                                    rows[index]['text']!,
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
            );
          },
        ),
      ),
    );
  }
}
