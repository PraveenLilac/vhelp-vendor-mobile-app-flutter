import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/models/star_data.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/star_view.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

DateFormat formatter = DateFormat('dd-MM-yyyy');
DateFormat timeFormatter = DateFormat('h:mm a');

class ChangedHistoryDetailsScreen extends StatelessWidget {
  const ChangedHistoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Static dummy data replacing API calls
    const String orderNumber = "CS78945";
    const String customerName = "Sarah Ahmed";
    const String customerAddress = "Business Bay, Tower 42, Dubai";
    const String formattedTimeSlotDate = "20-01-2025";
    const String orderTotal = "450";

    // Additional order details
    const String serviceId = "12345";
    const String startDate = "2025-01-20";
    const String startTime = "10:00 AM";
    const String orderType = "Weekly Cleaning";
    const int noOfHours = 4;
    const int noOfMaids = 2;
    const int noOfDays = 7;
    const int totalManHours = 28;
    const String couponDiscount = "50";
    const String paymentStatus = "Paid";
    const String status = "Completed";
    const String shippingAddress = "Business Bay, Tower 42, Apt 2505, Dubai";
    const String userLatitude = "25.1872";
    const String userLongitude = "55.2707";

    // Rating data
    const bool hasRating = true;
    const String rating = "4.8";
    const String review =
        "Outstanding cleaning service! The team was punctual, professional, and very thorough. They paid attention to every detail and left my office spotless. Highly recommended for commercial cleaning needs.";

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
                  Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: formattedTimeSlotDate,
                            style: poppinsRegular.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeLarge,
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
                            text: startTime,
                            style: poppinsRegular.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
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
                                  Text(customerName,
                                      style: poppinsBold.copyWith(
                                          color: Theme.of(context).shadowColor,
                                          fontSize:
                                              Dimensions.fontSizeDefault)),
                                  Text(customerAddress,
                                      style: poppinsRegular.copyWith(
                                          color: Theme.of(context).shadowColor,
                                          fontSize: Dimensions.fontSizeSmall)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(
                              vertical: Dimensions.PADDING_SIZE_SMALL),
                          height: 0.5,
                          width: width,
                          color: const Color(0xffEDEDED),
                        ),
                      ],
                    ),
                  ),
                  Container(
                      padding: EdgeInsets.symmetric(
                          vertical: Dimensions.PADDING_SIZE_DEFAULT,
                          horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Item",
                                        style: poppinsRegular.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize:
                                                Dimensions.fontSizeDefault)),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Qty",
                                        style: poppinsRegular.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize:
                                                Dimensions.fontSizeDefault)),
                                  ],
                                ),
                              ),
                              Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text("Price",
                                        style: poppinsRegular.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize:
                                                Dimensions.fontSizeDefault)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                        ],
                      )),
                  Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: Dimensions.PADDING_SIZE_DEFAULT),
                    height: 0.5,
                    width: width,
                    color: const Color(0xffEDEDED),
                  ),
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

            // Order Details Information Cards
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoCard("Order Number", orderNumber),
                _buildInfoCard("Service ID", serviceId),
                _buildInfoCard("Start Date", startDate),
                _buildInfoCard("Start Time", startTime),
                _buildInfoCard("Order Type", orderType),
                _buildInfoCard("No. of Hours", noOfHours.toString()),
                _buildInfoCard("No. of Maids", noOfMaids.toString()),
                _buildInfoCard("No. of Days", noOfDays.toString()),
                _buildInfoCard("Total Man Hours", totalManHours.toString()),
                _buildInfoCard("Coupon Discount", "AED $couponDiscount"),
                _buildInfoCard("Order Total", "AED $orderTotal"),
                _buildInfoCard("Payment Status", paymentStatus),
                _buildInfoCard("Status", status),
                _buildInfoCard("Address", shippingAddress),
                _buildInfoCard("User Lat", userLatitude),
                _buildInfoCard("User Lng", userLongitude),
              ],
            ),

            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),

            // Rating & Review Section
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
                                    children: [
                                      Container(
                                        color: Theme.of(context).cardColor,
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: const Color(0xffF8F8FA),
                                              borderRadius:
                                                  BorderRadius.circular(5)),
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Text(
                                                "Order ID: $orderNumber",
                                                style: poppinsRegular.copyWith(
                                                    color: Theme.of(context)
                                                        .hintColor,
                                                    fontSize: Dimensions
                                                        .fontSizeExtraSmall)),
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                      StarRowWidget(
                                          starData: StarData(
                                              filledStars:
                                                  double.parse(rating).toInt(),
                                              outlinedStars: 5 -
                                                  double.parse(rating).toInt(),
                                              text: "")),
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

Widget _buildInfoCard(String title, String value) {
  return Card(
    margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    elevation: 2,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$title:",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    ),
  );
}
