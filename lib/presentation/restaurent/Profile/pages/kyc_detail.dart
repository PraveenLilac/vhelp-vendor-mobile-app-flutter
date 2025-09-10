import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';

class KycDetailsScreen extends StatelessWidget {
  KycDetailsScreen({super.key});

  final String screenKey = "kyc-screen";

  // Dummy static KYC details
  final List<Map<String, String>> dummyKycDetails = [
    {"heading": "Bank Name", "text": "ABC Bank"},
    {"heading": "Bank Account Number", "text": "1234567890"},
    {"heading": "Bank IFSC Code", "text": "ABC0123456"},
    {"heading": "Trade License", "text": "TRD-5678"},
    {"heading": "Trade License Expiry", "text": "2025-12-31"},
  ];

  final String dummyTradeLicenseImage =
      "https://via.placeholder.com/400x200.png?text=Trade+License+Image";
  final String dummyBankDocumentImage =
      "https://via.placeholder.com/400x200.png?text=Bank+Document+Image";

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
      body: SafeArea(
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
                  itemCount: dummyKycDetails.length,
                  itemBuilder: (context, index) {
                    return EntryAnimation(
                      screenKey: screenKey,
                      delay: Duration(milliseconds: index * 100),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dummyKycDetails[index]['heading']!,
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
                                child: Text(dummyKycDetails[index]['text']!,
                                    style: poppinsRegular.copyWith(
                                        color: Theme.of(context).shadowColor,
                                        fontSize: Dimensions.fontSizeDefault)),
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
                        dummyTradeLicenseImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text("Bank Document",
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
                        dummyBankDocumentImage,
                        fit: BoxFit.cover,
                      ),
                    ),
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
