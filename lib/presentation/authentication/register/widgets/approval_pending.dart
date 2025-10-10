import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/widgets/circular_progress.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/header.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/login/login_screen.dart';

class ApprovalPendingPage extends StatefulWidget {
  const ApprovalPendingPage({Key? key}) : super(key: key);

  @override
  State<ApprovalPendingPage> createState() => _ApprovalPendingPageState();
}

class _ApprovalPendingPageState extends State<ApprovalPendingPage> {
  final String screenKey = "approval-pending-screen";

  void _onLoaderComplete() {
    // Optional: Add any action when loader completes
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgGrey,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: Duration(milliseconds: 200),
                        child: SizedBox(
                          width: 100,
                          height: 100,
                          child: CircularTimeLoader(
                            duration: Duration(seconds: 5),
                            color: AppColors.lightGreen,
                            onEnd: _onLoaderComplete,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: Duration(milliseconds: 300),
                        child: Text(
                          "Approval Pending",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                      EntryAnimation(
                        screenKey: screenKey,
                        delay: Duration(milliseconds: 400),
                        child: Text(
                          "It is a long established fact that a reader will\nbe distracted by the readable of a page\nwhen looking at its layout.",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade500,
                            fontSize: 12.sp,
                            height: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              EntryAnimation(
                screenKey: screenKey,
                delay: Duration(milliseconds: 500),
                child: CustomButton(
                  onPress: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  color: Colors.grey.shade300,
                  widget: Container(
                    height: height * 0.063,
                    child: Center(
                      child: Text(
                        "Home",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
