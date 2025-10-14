import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class StaffProfileHead extends StatelessWidget {
  final DeliveryPartnerModel? staffdetails;
  const StaffProfileHead({super.key, this.staffdetails});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Profile image with fallback
              Container(
                width: MediaQuery.of(context).size.width / 4,
                height: MediaQuery.of(context).size.width / 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                ),
                child: staffdetails?.imageUrl != null &&
                        staffdetails!.imageUrl!.isNotEmpty
                    ? ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: staffdetails!.imageUrl!,
                          width: MediaQuery.of(context).size.width / 4,
                          height: MediaQuery.of(context).size.width / 4,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey[300],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.lightGreen,
                            child: Center(
                              child: Text(
                                staffdetails?.name?.isNotEmpty == true
                                    ? staffdetails!.name!
                                        .substring(0, 1)
                                        .toUpperCase()
                                    : 'S',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 32,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    : Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.lightGreen,
                        ),
                        child: Center(
                          child: Text(
                            staffdetails?.name?.isNotEmpty == true
                                ? staffdetails!.name!
                                    .substring(0, 1)
                                    .toUpperCase()
                                : 'S',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 32,
                            ),
                          ),
                        ),
                      ),
              ),
              Positioned(
                bottom: -10,
                left: 0,
                right: 0,
                child: Container(
                  decoration: const BoxDecoration(
                      color: Colors.black26, shape: BoxShape.circle),
                  padding: const EdgeInsets.all(5),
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
                color: const Color(0xffF8F8FA),
                borderRadius: BorderRadius.circular(2)),
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            child: Text(staffdetails?.deliveryPartnerCode ?? "Partner ID",
                style: poppinsRegular.copyWith(
                    color: Theme.of(context).hintColor,
                    fontSize: Dimensions.fontSizeExtraSmall)),
          ),
        ],
      ),
    );
  }
}
