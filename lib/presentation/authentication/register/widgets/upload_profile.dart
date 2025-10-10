import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:cropperx/cropperx.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/authentication/authentication_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/widgets/approval_pending.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/header.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/widgets/custom_button.dart';
import 'package:image_picker/image_picker.dart';

class LogoUploadPage extends StatefulWidget {
  final Map<String, dynamic> registrationData;

  const LogoUploadPage({Key? key, required this.registrationData})
      : super(key: key);

  @override
  State<LogoUploadPage> createState() => _LogoUploadPageState();
}

class _LogoUploadPageState extends State<LogoUploadPage> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final String screenKey = "photo-screen";
  final GlobalKey _cropperKey = GlobalKey(debugLabel: 'cropperKey');

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final croppedBytes = await showDialog<Uint8List?>(
        context: context,
        builder: (context) {
          return Dialog(
            child: SizedBox(
              width: 350,
              height: 400,
              child: Column(
                children: [
                  Expanded(
                    child: Cropper(
                      cropperKey: _cropperKey,
                      image: Image.file(File(image.path)),
                      overlayType: OverlayType.circle,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          final croppedData = await Cropper.crop(
                            cropperKey: _cropperKey,
                          );
                          Navigator.of(context).pop(croppedData);
                        },
                        child: Text('Crop'),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          );
        },
      );

      if (croppedBytes != null) {
        // Resize to 150x150 if needed
        final codec = await instantiateImageCodec(
          croppedBytes,
          targetWidth: 150,
          targetHeight: 150,
        );
        final frame = await codec.getNextFrame();
        final byteData =
            await frame.image.toByteData(format: ImageByteFormat.png);
        final resizedBytes = byteData!.buffer.asUint8List();

        // Save to a temporary file
        final tempDir = Directory.systemTemp;
        final tempFile = await File('${tempDir.path}/cropped_logo.png')
            .writeAsBytes(resizedBytes);

        setState(() {
          _selectedImage = tempFile;
        });
      }
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('authToken');
  }

  void _registerVendor(BuildContext context) {
    final data = widget.registrationData;

    context.read<AuthenticationBloc>().add(
          AuthenticationEvent.registerVendor(
            vendorName: data['vendorName'],
            serviceId: data['serviceId'],
            categoryId: data['categoryId'],
            ownerName: data['ownerName'],
            regMobileNo: data['regMobileNo'],
            email: data['email'],
            cityId: data['cityId'],
            areaId: data['areaId'],
            latitude: data['latitude'],
            longitude: data['longitude'],
            logo: _selectedImage,
          ),
        );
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
                      child:
                          BlocConsumer<AuthenticationBloc, AuthenticationState>(
                        listener: (context, state) {
                          state.vendorRegistrationResult.fold(() {}, (result) {
                            result.fold(
                              (failure) {
                                showCustomSnackBar(
                                  context: context,
                                  text: failure.errorMsg,
                                  isError: true,
                                );
                              },
                              (response) {
                                if (response.isSuccess) {
                                  showCustomSnackBar(
                                    context: context,
                                    text: response.errormessage,
                                  );
                                  // Navigate to approval pending page
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const ApprovalPendingPage()),
                                    (Route<dynamic> route) => false,
                                  );
                                } else {
                                  showCustomSnackBar(
                                    context: context,
                                    text: response.errormessage,
                                    isError: true,
                                  );
                                }
                              },
                            );
                          });
                        },
                        builder: (context, state) {
                          return CustomButton(
                            onPress: () async {
                              if (!state.loading) {
                                if (_selectedImage != null) {
                                  _registerVendor(context);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Please select an image first'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              }
                            },
                            color: AppColors.lightGreen,
                            widget: Container(
                              height: height * 0.063,
                              child: Center(
                                child: state.loading
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : Text(
                                        "Register",
                                        style: poppinsBold.copyWith(
                                          color: Colors.white,
                                          fontSize: Dimensions.fontSizeDefault,
                                        ),
                                      ),
                              ),
                            ),
                          );
                        },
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
