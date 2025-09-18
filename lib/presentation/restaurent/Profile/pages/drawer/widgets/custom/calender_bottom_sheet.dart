import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/theme/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';

class DatePicker {
  Future<DateTime?> openDatePicker(BuildContext context,
      {bool allowPreviousDates = false, bool isPreviousOnly = false}) async {
    DateTime selectedDate = DateTime.now();

    DateTime? pickedDate = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final height = MediaQuery.of(context).size.height;
            final width = MediaQuery.of(context).size.width;

            return Container(
              height: height * 0.7,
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
                            topLeft:
                                Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                            topRight:
                                Radius.circular(Dimensions.RADIUS_EXTRA_LARGE),
                          ),
                        ),
                        height: height * 0.065,
                        child: Center(
                          child: Text(
                            "Select Date",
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
                          padding:
                              EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                          color: Theme.of(context).cardColor,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                              // Selected date display
                              Text(
                                "Selected Date",
                                style: poppinsMedium.copyWith(
                                  fontSize: Dimensions.fontSizeDefault,
                                  color: Color(0xff393048),
                                ),
                              ),

                              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                              // Date display container
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: Dimensions.PADDING_SIZE_DEFAULT,
                                  vertical: Dimensions.PADDING_SIZE_DEFAULT,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[50],
                                  border: Border.all(color: Colors.grey[300]!),
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.RADIUS_SMALL),
                                ),
                                child: Text(
                                  DateFormat('EEE, yyyy MMMM dd')
                                      .format(selectedDate),
                                  style: poppinsRegular.copyWith(
                                    fontSize: Dimensions.fontSizeDefault,
                                    color: Color(0xff393048),
                                  ),
                                ),
                              ),

                              SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),

                              // Calendar with green selection
                              Expanded(
                                child: Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme:
                                        Theme.of(context).colorScheme.copyWith(
                                              primary: AppColors
                                                  .lightGreen, // Selected date background
                                              onPrimary: Colors
                                                  .white, // Selected date text
                                              surface: Colors
                                                  .white, // Calendar background
                                              onSurface: Colors
                                                  .black, // Default text color
                                            ),
                                  ),
                                  child: CalendarDatePicker(
                                    initialDate: selectedDate,
                                    firstDate: DateTime(1950),
                                    lastDate: isPreviousOnly
                                        ? DateTime.now()
                                        : DateTime(2101),
                                    selectableDayPredicate: (DateTime date) {
                                      if (allowPreviousDates) {
                                        return true;
                                      } else {
                                        return date.isAfter(DateTime.now()
                                            .subtract(const Duration(days: 1)));
                                      }
                                    },
                                    onDateChanged: (DateTime date) {
                                      setState(() {
                                        selectedDate = date;
                                      });
                                    },
                                  ),
                                ),
                              ),

                              // Save button
                              CustomButtonColor(
                                buttonColor: AppColors.lightGreen,
                                buttonText: "Save",
                                transparent: true,
                                height: height * 0.063,
                                margin: EdgeInsets.all(
                                    Dimensions.PADDING_SIZE_DEFAULT),
                                onPressed: () {
                                  Navigator.of(context).pop(selectedDate);
                                },
                                width: width,
                                radius: 15,
                                fontSize: Dimensions.fontSizeDefault,
                              ),

                              // Helper text
                              Center(
                                child: Text(
                                  "Choose your preferred date from the calendar",
                                  style: poppinsRegular.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                    color: Theme.of(context).hintColor,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: true,
                                ),
                              ),

                              SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    return pickedDate;
  }
}
