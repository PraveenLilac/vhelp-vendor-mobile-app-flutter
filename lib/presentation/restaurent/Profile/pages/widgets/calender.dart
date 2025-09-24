import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class CalendarShow extends StatelessWidget {
  final String onYearSelected;
  const CalendarShow({super.key, required this.onYearSelected});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: 40,
      width: width / 4,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(width: 0.5, color: Theme.of(context).hintColor)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(Images.calendar),
          Text(onYearSelected,
              style: poppinsRegular.copyWith(
                  color: Theme.of(context).shadowColor,
                  fontSize: Dimensions.fontSizeDefault)),
          SvgPicture.asset(Images.arrow),
        ],
      ),
    );
  }
}
