import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';



class RestBottomCard extends StatelessWidget {
  final String maidDashIcons;
  const RestBottomCard({super.key, required this.maidDashIcons,});

  @override
  Widget build(BuildContext context) {
    return CardContainer(
        height: 52,
        width: 52,
        boxDecoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
          borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
        ),
        child: Container(

            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_SMALL),

            child: SvgPicture.asset(maidDashIcons,color: Theme.of(context).secondaryHeaderColor,)),);
  }
}
