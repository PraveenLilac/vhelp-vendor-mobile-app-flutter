import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/timeline.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/star_view.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/time_line_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

DateFormat formatter = DateFormat('dd-MM-yyyy');
DateFormat timeFormatter = DateFormat('h:mm a');

class MaidHistoryDetailsScreen extends StatefulWidget {
  const MaidHistoryDetailsScreen({super.key});

  @override
  State<MaidHistoryDetailsScreen> createState() =>
      _MaidHistoryDetailsScreenState();
}

class _MaidHistoryDetailsScreenState extends State<MaidHistoryDetailsScreen> {
  // Static data instead of API calls
  final String orderNumber = "HB45632";
  final String customerName = "Ahmed Al-Rashid";
  final String customerAddress = "Al Marina Tower, 45th Floor, Dubai Marina";
  final String workStartTime = "09:00 AM";
  final String workEndTime = "02:00 PM";
  final String orderTotal = "275";
  final String orderDate = "15-01-2025";

  // Static timeline events
  final List<TimelineEvent> timelineEvents = [
    TimelineEvent(
      work: "Order Placed",
      time: "10:30 AM",
      date: "13-01-2025",
      isActive: true,
    ),
    TimelineEvent(
      work: "Service Confirmed",
      time: "11:30 AM",
      date: "13-01-2025",
      isActive: true,
    ),
    TimelineEvent(
      work: "Maid Assigned",
      time: "08:00 AM",
      date: "14-01-2025",
      isActive: true,
    ),
    TimelineEvent(
      work: "Service Started",
      time: "09:00 AM",
      date: "15-01-2025",
      isActive: true,
    ),
    TimelineEvent(
      work: "Service Completed",
      time: "02:00 PM",
      date: "15-01-2025",
      isActive: true,
    ),
  ];

  // Static rating data
  final bool hasRating = true;
  final String rating = "4.5";
  final String review =
      "Excellent service! The maid was very professional and thorough. My house looks spotless. Highly recommend this service to everyone.";
  final DateTime reviewDate = DateTime.now().subtract(Duration(hours: 12));

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: orderNumber,
      ),
      body: SingleChildScrollView(
        padding:
            EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Details Card
            CardContainer(
              color: Theme.of(context).cardColor,
              radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: AppColors.lightGreen,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(Dimensions.RADIUS_LARGE),
                            topRight:
                                Radius.circular(Dimensions.RADIUS_LARGE))),
                    height: MediaQuery.of(context).size.height * 0.063,
                    child: Center(
                      child: Text(
                        "Order ID: $orderNumber",
                        style: poppinsBold.copyWith(
                          color: Theme.of(context).cardColor,
                          fontSize: Dimensions.fontSizeLarge,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                  // Date and Time
                  Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: workStartTime,
                            style: poppinsRegular.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                          TextSpan(
                            text: " | ",
                            style: poppinsRegular.copyWith(
                              color: AppColors.lightGreen,
                              fontSize: Dimensions.fontSizeLarge,
                            ),
                          ),
                          TextSpan(
                            text: workEndTime,
                            style: poppinsRegular.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeDefault,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                  // Customer Information
                  Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffF8F8FA),
                        borderRadius:
                            BorderRadius.circular(Dimensions.RADIUS_SMALL)),
                    margin: EdgeInsets.symmetric(
                        horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                    padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              Images.userred,
                              color: AppColors.lightGreen,
                            ),
                            SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    customerName,
                                    style: poppinsBold.copyWith(
                                        color: Theme.of(context).shadowColor,
                                        fontSize: Dimensions.fontSizeDefault),
                                  ),
                                  Text(
                                    customerAddress,
                                    style: poppinsRegular.copyWith(
                                        color: Theme.of(context).shadowColor,
                                        fontSize: Dimensions.fontSizeSmall),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                    height: 0.5,
                    width: width,
                    color: const Color(0xffEDEDED),
                  ),

                  // Total Amount
                  Container(
                    margin: EdgeInsets.symmetric(
                        vertical: Dimensions.PADDING_SIZE_DEFAULT,
                        horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                    padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                    decoration: BoxDecoration(
                        color: const Color(0xffF8F8FA),
                        borderRadius:
                            BorderRadius.circular(Dimensions.RADIUS_DEFAULT)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total",
                            style: poppinsBold.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeDefault)),
                        Text("AED $orderTotal",
                            style: poppinsBold.copyWith(
                                color: Theme.of(context).shadowColor,
                                fontSize: Dimensions.fontSizeDefault)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

            // Timeline Section
            MaidApiTimelinePage(events: timelineEvents),

            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

            // Rating and Review Section
            GestureDetector(
              onTap: () {
                // Navigation logic if needed
              },
              child: CardContainer(
                color: Theme.of(context).cardColor,
                radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
                child: Container(
                  width: width,
                  padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                  child: Column(
                    children: [
                      Text("Rating & Review",
                          style: poppinsBold.copyWith(
                              color: AppColors.lightGreen,
                              fontSize: Dimensions.fontSizeDefault)),
                      SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

                      // Display rating if available
                      hasRating
                          ? Container(
                              padding: EdgeInsets.all(
                                  Dimensions.PADDING_SIZE_DEFAULT),
                              margin: EdgeInsets.only(
                                  bottom: Dimensions.PADDING_SIZE_SMALL),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.RADIUS_LARGE)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            color: const Color(0xffF8F8FA),
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                        padding: const EdgeInsets.all(5.0),
                                        child: Text("Order ID: $orderNumber",
                                            style: poppinsRegular.copyWith(
                                                color:
                                                    Theme.of(context).hintColor,
                                                fontSize: Dimensions
                                                    .fontSizeExtraSmall)),
                                      ),
                                      Row(
                                        children: [
                                          StarRowWidget(
                                            starData: StarData(
                                                filledStars:
                                                    double.parse(rating)
                                                        .toInt(),
                                                outlinedStars: 5 -
                                                    double.parse(rating)
                                                        .toInt(),
                                                text: ""),
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            DateFormat('yyyy-MM-dd')
                                                .format(reviewDate),
                                            style: poppinsRegular.copyWith(
                                                color:
                                                    Theme.of(context).hintColor,
                                                fontSize:
                                                    Dimensions.fontSizeSmall),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                      height: Dimensions.PADDING_SIZE_DEFAULT),
                                  Text(
                                    review,
                                    style: poppinsRegular.copyWith(
                                        color: Theme.of(context).shadowColor,
                                        fontSize: Dimensions.fontSizeSmall),
                                  ),
                                ],
                              ),
                            )
                          : Row(
                              children: [
                                Text(
                                  "No reviews available",
                                  style: TextStyle(
                                      fontSize: Dimensions.fontSizeSmall),
                                ),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
          ],
        ),
      ),
    );
  }
}
