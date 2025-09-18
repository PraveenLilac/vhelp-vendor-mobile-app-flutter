import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/employee_screen.dart';


class StaffProfileHead extends StatelessWidget {
  final DummyStaff? staffdetails;
  const StaffProfileHead({super.key, this.staffdetails});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // FastCacheImage(imageUrl: staffdetails?.imageUrl??"",height: Get.width/4,width: Get.width/4,),
              CachedNetworkImage(imageUrl: staffdetails?.imageUrl ?? ""),
              Positioned(
                bottom: -10,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black26, shape: BoxShape.circle),
                  padding: EdgeInsets.all(5),
                  child: SvgPicture.asset(Images.cam),
                ),
              ),
              // Positioned(right:-width/3,child: Icon(Icons.edit,color: Theme.of(context).secondaryHeaderColor,)),
            ],
          ),
          SizedBox(
            height: Dimensions.PADDING_SIZE_SMALL,
          ),
          Text(staffdetails?.name ?? "Staff name",
              style: poppinsBold.copyWith(
                  color: Theme.of(context).shadowColor,
                  fontSize: Dimensions.fontSizeLarge)),
          Container(
            decoration: BoxDecoration(
                color: Color(0xffF8F8FA),
                borderRadius: BorderRadius.circular(2)),
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            child: Text(staffdetails?.staffCode ?? "Staff ID",
                style: poppinsRegular.copyWith(
                    color: Theme.of(context).hintColor,
                    fontSize: Dimensions.fontSizeExtraSmall)),
          ),
        ],
      ),
    );
  }
}
