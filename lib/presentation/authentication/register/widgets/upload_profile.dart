import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/widgets/approval_pending.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/header.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/custom_button.dart';
import 'package:image_picker/image_picker.dart';

class LogoUploadPage extends StatefulWidget {
  const LogoUploadPage({Key? key}) : super(key: key);

  @override
  State<LogoUploadPage> createState() => _LogoUploadPageState();
}

class _LogoUploadPageState extends State<LogoUploadPage> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final String screenKey = "photo-screen";

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('authToken');
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                child: EntryAnimation(
                  screenKey: screenKey,
                  delay: Duration(milliseconds: 100),
                  child: HeaderView(
                    loginImage: Images.photo,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: height / 1.45,
                width: width,
                padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    EntryAnimation(
                      screenKey: screenKey,
                      delay: Duration(milliseconds: 200),
                      child: Text(
                        "Upload",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).shadowColor,
                          fontSize: Dimensions.fontSizeOverLarge,
                        ),
                      ),
                    ),
                    EntryAnimation(
                      screenKey: screenKey,
                      delay: const Duration(milliseconds: 300),
                      child: Text(
                        "Your Logo",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).shadowColor,
                          fontSize: Dimensions.fontSizeOverLarge,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    EntryAnimation(
                      screenKey: screenKey,
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        "Good lighting to make a positive impression",
                        style: GoogleFonts.poppins(
                          color: Theme.of(context).hintColor,
                          fontSize: Dimensions.fontSizeDefault,
                        ),
                      ),
                    ),
                    const Spacer(),
                    EntryAnimation(
                      screenKey: screenKey,
                      delay: const Duration(milliseconds: 500),
                      child: GestureDetector(
                        onTap: () async {
                          _pickImage();
                        },
                        child: Container(
                          height: height / 4,
                          decoration: const BoxDecoration(
                            color: Color(0xffF8F8FA),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: _selectedImage == null
                                ? SvgPicture.asset(
                                    Images.cam,
                                    height: 40,
                                  )
                                : ClipOval(
                                    child: Image.file(
                                      _selectedImage!,
                                      fit: BoxFit.cover,
                                      height: height / 4,
                                      width: height / 4,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(height: 20),
                    EntryAnimation(
                      screenKey: screenKey,
                      delay: const Duration(milliseconds: 600),
                      child: CustomButton(
                        onPress: () async {
                          if (_selectedImage != null) {
                            // Handle image upload logic here
                            print('Image selected: ${_selectedImage!.path}');
                            // TODO: Implement actual upload logic
                          } else {
                            // Show error message
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Please select an image first'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                          CustomNavigator.navigate(const ApprovalPendingPage());
                        },
                        color: AppColors.lightGreen,
                        widget: Container(
                          height: height * 0.063,
                          child: Center(
                            child: Text(
                              "Continue",
                              style: poppinsBold.copyWith(
                                color: Colors.white,
                                fontSize: Dimensions.fontSizeDefault,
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
          ],
        ),
      ),
    );
  }
}

// Page 3: Approval Pending Page
