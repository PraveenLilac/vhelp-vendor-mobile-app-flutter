import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/reviews.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/star_view.dart';


class ReviewList extends StatelessWidget {
  const ReviewList({super.key, this.reviewList});
  final String screenKey = "review-screen";
  final List<DummyReview>? reviewList;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: reviewList?.length ?? 0,
      itemBuilder: (context, index) {
        DummyReview review = reviewList![index];
        return EntryAnimation(
          screenKey: screenKey,
          delay: Duration(milliseconds: 200 + (index * 100)),
          child: Container(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      color: Theme.of(context).cardColor,
                      child: Container(
                        decoration: BoxDecoration(
                            color: const Color(0xffF8F8FA),
                            borderRadius: BorderRadius.circular(5)),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Text("Order ID: ${review.orderId}",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).hintColor,
                                  fontSize: Dimensions.fontSizeSmall)),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StarRowWidget(
                            starData: StarData(
                                filledStars:
                                    double.parse(review.rating ?? "").toInt(),
                                outlinedStars: 5 -
                                    double.parse(review.rating ?? "").toInt(),
                                text: "")),
                        // Row(
                        //   children: List.generate(5, (index) {
                        //   return Padding(
                        //       padding:const EdgeInsets.symmetric(horizontal: 5.0),
                        //       // child: SvgPicture.asset(Images.starfill),

                        //     );
                        //   }),
                        // ),
                        const SizedBox(width: 4),
                        Text(
                          DateFormat('yyyy-MM-dd').format(review.createdAt!),
                          style: poppinsRegular.copyWith(
                              color: Theme.of(context).hintColor,
                              fontSize: Dimensions.fontSizeSmall),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: Dimensions.PADDING_SIZE_SMALL,
                ),
                
                 Text(
                  review.user?.name ?? "",
                  style: poppinsRegular.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeSmall),
                ),
                  SizedBox(
                  height: Dimensions.PADDING_SIZE_SMALL,
                ),
                Text(
                  review.review ?? "",
                  style: poppinsRegular.copyWith(
                      color: Theme.of(context).shadowColor,
                      fontSize: Dimensions.fontSizeSmall),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
