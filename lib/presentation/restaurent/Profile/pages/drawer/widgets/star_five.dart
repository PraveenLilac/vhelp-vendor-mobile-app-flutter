import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';



class Starfive extends StatelessWidget {
  final StarData starData;
  const Starfive({super.key, required this.starData});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
            starData.filledStars,
                (index) => Padding(
              padding: EdgeInsets.symmetric(
              horizontal: 5.0),
              child: SvgPicture.asset(Images.starfill),
            )),
        SizedBox(width: 8),
        Text(starData.text,
                style: poppinsRegular.copyWith(
                color: Theme.of(context).shadowColor,
                fontSize: Dimensions.PADDING_SIZE_DEFAULT)),
      ],
    );
  }
}
