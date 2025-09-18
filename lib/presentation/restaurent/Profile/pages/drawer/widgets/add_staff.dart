import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/custom_checkbox.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/dob_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/dropdown.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/mob_field.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

import 'custom/custom_textfield.dart';

class AddStaffScreen extends StatefulWidget {
  const AddStaffScreen({super.key});

  @override
  State<AddStaffScreen> createState() => _AddStaffScreenState();
}

class _AddStaffScreenState extends State<AddStaffScreen> {
  final String screenKey = "add-staff-screen";

  // Local controllers (no API)
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  DateTime? selectedDob;
  String? selectedGender;
  String? selectedCity;
  String? imagePath;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Add Service Staff",
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EntryAnimation(
              screenKey: screenKey,
              delay: const Duration(milliseconds: 100),
              child: GestureDetector(
                onTap: () {
                  // Replace with local image picker
                },
                child: CardContainer(
                  radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
                  color: Theme.of(context).cardColor,
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    width: width,
                    child: Column(
                      children: [
                        imagePath == null
                            ? Column(
                                children: [
                                  SvgPicture.asset(Images.upload),
                                  const SizedBox(height: 10),
                                  Text(
                                    "Add staff image",
                                    style: poppinsRegular.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeDefault,
                                    ),
                                  ),
                                ],
                              )
                            : Image.file(
                                File(imagePath!),
                                fit: BoxFit.cover,
                                height: height / 6,
                                width: height / 6,
                              ),
                        const SizedBox(height: 10),
                        Container(
                          height: 35.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                            color: const Color(0xffF8F8FA),
                            borderRadius: BorderRadius.circular(
                                Dimensions.RADIUS_DEFAULT),
                          ),
                          child: Center(
                            child: Text(
                              "Upload",
                              style: poppinsRegular.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text("Full Name"),
            CustomTextField(
              controller: nameController,
              hintText: "Enter staff full name",
              onSubmit: () {},
              inputType: TextInputType.text,
              divider: true,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                CustomCheckbox(
                  value: selectedGender == "Male",
                  onChanged: (_) {
                    setState(() => selectedGender = "Male");
                  },
                ),
                const SizedBox(width: 10),
                const Text("Male"),
                const SizedBox(width: 20),
                CustomCheckbox(
                  value: selectedGender == "Female",
                  onChanged: (_) {
                    setState(() => selectedGender = "Female");
                  },
                ),
                const SizedBox(width: 10),
                const Text("Female"),
              ],
            ),
            const SizedBox(height: 20),
            Text("Email"),
            CustomTextField(
              controller: emailController,
              hintText: "Enter email",
              onSubmit: () {},
              inputType: TextInputType.text,
              divider: true,
            ),
            const SizedBox(height: 20),
            Text("Contact Number"),
            const MobTextField(),
            const SizedBox(height: 20),
            Text("Date of Birth"),

// Replace your GestureDetector code with this:
            DobWidget(
              isDob: true,
              date: selectedDob,
              borderColor: Colors.grey.shade400,
              fillColor: Colors.transparent,
              headerText: "Select DOB",
              // Optional: Add unfocus callback if you have focus management
              unfocus: () {
                // Unfocus any text fields if needed
                FocusScope.of(context).unfocus();
              },
            ),
            const SizedBox(height: 20),
            Text("City"),
            CustomDropdown(
              focusColor: Theme.of(context).secondaryHeaderColor,
              focusNode: FocusNode(),
              items: const ["New York", "Los Angeles", "Chicago", "Miami"],
              selectedItem: selectedCity,
              onChanged: (val) {
                setState(() => selectedCity = val);
              },
              iconPath: "assets/icons/arrow-down.svg",
              textStyle: poppinsRegular.copyWith(
                color: Theme.of(context).shadowColor,
                fontSize: Dimensions.fontSizeDefault,
              ),
            ),
            const SizedBox(height: 30),
            CustomButtonColor(
              buttonColor: AppColors.lightGreen,
              transparent: true,
              buttonText: "Submit",
              height: 60,
              margin: const EdgeInsets.all(5),
              onPressed: () {},
              width: double.infinity,
              radius: 16,
              fontSize: 16,
            ),
          ],
        ),
      ),
    );
  }
}
