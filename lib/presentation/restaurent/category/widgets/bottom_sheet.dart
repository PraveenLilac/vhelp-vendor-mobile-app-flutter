import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';

class CategoryBottomSheet extends StatefulWidget {
  final double? heights;

  const CategoryBottomSheet({
    Key? key,
    this.heights,
  }) : super(key: key);

  @override
  State<CategoryBottomSheet> createState() => _CategoryBottomSheetState();
}

class _CategoryBottomSheetState extends State<CategoryBottomSheet> {
  final TextEditingController categoryController = TextEditingController();
  int? _vendorId; // Local variable to store vendor_id

  @override
  void initState() {
    super.initState();
    _loadVendorId();
  }

  Future<void> _loadVendorId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _vendorId = prefs.getInt('vendor_id');
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return SingleChildScrollView(
      // This ensures the bottom sheet moves up with the keyboard
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: widget.heights ?? height * 0.4,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Positioned close button
            Positioned(
              left: 0,
              right: 0,
              top: -100,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                  ),
                  child: SvgPicture.asset(Images.close),
                ),
              ),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with dark background
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xff393048),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                      topRight: Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                    ),
                  ),
                  height: height * 0.065,
                  child: Center(
                    child: Text(
                      "Add New Category",
                      style: poppinsBold.copyWith(
                        color: Theme.of(context).cardColor,
                        fontSize: Dimensions.fontSizeExtraLarge,
                      ),
                    ),
                  ),
                ),

                // Content area
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                    color: Theme.of(context).cardColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                        // Category name label
                        Text(
                          "Category name",
                          style: poppinsMedium.copyWith(
                            fontSize: Dimensions.fontSizeDefault,
                            color: Color(0xff393048),
                          ),
                        ),

                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                        // Text input field
                        TextField(
                          controller: categoryController,
                          decoration: InputDecoration(
                            hintText: "Enter your Category Name",
                            hintStyle: poppinsRegular.copyWith(
                              color: Theme.of(context).hintColor,
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Dimensions.RADIUS_SMALL),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Dimensions.RADIUS_SMALL),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(
                                  Dimensions.RADIUS_SMALL),
                              borderSide: BorderSide(
                                color: Theme.of(context).secondaryHeaderColor,
                                width: 2,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: Dimensions.PADDING_SIZE_DEFAULT,
                              vertical: Dimensions.PADDING_SIZE_DEFAULT,
                            ),
                          ),
                          style: poppinsRegular.copyWith(
                            fontSize: Dimensions.fontSizeDefault,
                            color: Color(0xff393048),
                          ),
                        ),

                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                        // Add button
                        CustomButtonColor(
                          buttonText: "Add",
                          buttonColor: AppColors.lightGreen,
                          transparent: true,
                          height: height * 0.063,
                          margin:
                              EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                          onPressed: () {
                            String categoryName =
                                categoryController.text.trim();
                            if (categoryName.isNotEmpty && _vendorId != null) {
                              // Dispatch the event to CategoryBloc
                              context.read<CategoryBloc>().add(
                                    StoreCategory(
                                      title: categoryName,
                                    ),
                                  );
                              Navigator.of(context).pop(); // Close bottom sheet
                            } else {
                              showCustomSnackBar(
                                  text: 'Please enter a category name.',
                                  isError: true);
                              print(
                                  "Please enter a category name and ensure vendor ID is loaded");
                              // Optionally show a snackbar or error message here
                            }
                          },
                          width: width,
                          radius: 15,
                          fontSize: Dimensions.fontSizeDefault,
                        ),
                        // Helper text
                        Center(
                          child: Text(
                            "Category will be added to the main category list",
                            style: poppinsRegular.copyWith(
                              fontSize: Dimensions.fontSizeSmall,
                              color: Theme.of(context).hintColor,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow
                                .ellipsis, // Optional: shows '...' if it exceeds 2 lines
                            softWrap: true,
                          ),
                        ),

                        Spacer(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    categoryController.dispose();
    super.dispose();
  }
}
