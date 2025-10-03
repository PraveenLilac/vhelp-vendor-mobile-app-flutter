import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';

class KycDetailsScreen extends StatelessWidget {
  KycDetailsScreen({super.key});

  final String screenKey = "kyc-screen";

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: AppBar(
        leading: IconButton(
          icon: SvgPicture.asset(Images.left),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("KYC Details"),
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final kyc = state.loggedVendorDetails?.kycInfo;
          List<Map<String, String>> rows = [
            {"heading": "Bank Name", "text": kyc?.bankName ?? ''},
            {
              "heading": "Bank Account Number",
              "text": kyc?.bankAccountNo ?? ''
            },
            {"heading": "Bank IFSC Code", "text": kyc?.bankIfscCode ?? ''},
            {"heading": "Trade License", "text": kyc?.tradeLicense ?? ''},
          ];

          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(rows[index]['heading']!,
                                  style: poppinsRegular.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeDefault)),
                              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                              Container(
                                height: 55,
                                width: width,
                                decoration: BoxDecoration(
                                  color: Color(0xffF8F8FA),
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.RADIUS_DEFAULT),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(left: 20.0),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(rows[index]['text']!,
                                        style: poppinsRegular.copyWith(
                                            color:
                                                Theme.of(context).shadowColor,
                                            fontSize:
                                                Dimensions.fontSizeDefault)),
                                  ),
                                ),
                              ),
                              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    if ((kyc?.tradeLicenseImageUrl ?? '').isNotEmpty) ...[
                      Text("Trade License",
                          style: poppinsRegular.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeDefault)),
                      const SizedBox(height: 10),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            height: 200,
                            child: Image.network(
                              kyc!.tradeLicenseImageUrl!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      )
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
