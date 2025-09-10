import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/history/transaction_detail.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/transaction.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class TransactionsInnerScreen extends StatelessWidget {
  // Replace the model with dummy data
  TransactionWeek? vendortransactionModel;

  TransactionsInnerScreen({super.key, required this.vendortransactionModel});

  final String screenKey = "transaction_inner-screen";

  @override
  Widget build(BuildContext context) {
    // You can remove Get.arguments completely
    // final args = Get.arguments;
    // if (args != null && args['listRevenue'] != null) {
    //   vendortransactionModel = args['listRevenue'];
    // }

    if (vendortransactionModel != null) {
      print('Year: ${vendortransactionModel!.year}');
      print('Week: ${vendortransactionModel!.week}');
      print('Date From: ${vendortransactionModel!.dateFrom}');
      print('Date To: ${vendortransactionModel!.dateTo}');
      print('Total Orders: ${vendortransactionModel!.totalOrders}');
      print('Completed Orders: ${vendortransactionModel!.completedOrders}');
      print('Total Revenue: ${vendortransactionModel!.totalRevenue}');
      print(
          'Vendor Total Amount: ${vendortransactionModel!.vendorTotalAmount}');
      print('Settled Orders: ${vendortransactionModel!.settledOrders}');
    }

    String settledOrdersDisplay = (vendortransactionModel?.settledOrders == "0")
        ? "Not Paid"
        : vendortransactionModel?.settledOrders ?? "N/A";
    Color settledOrdersColor = (vendortransactionModel?.settledOrders == "0")
        ? Colors.red
        : Colors.green;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: 'Week ${vendortransactionModel!.week.toString()} ',
      ),
      body: Padding(
        padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
        child: Column(
          children: [
            EntryAnimation(
              screenKey: screenKey,
              delay: Duration(milliseconds: 100),
              child: CardContainer(
                margin: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_SMALL),
                radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
                color: AppColors.tealvhelp,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimensions.PADDING_SIZE_DEFAULT,
                    vertical: Dimensions.PADDING_SIZE_DEFAULT,
                  ),
                  decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius:
                          BorderRadius.circular(Dimensions.RADIUS_LARGE)),
                  margin: EdgeInsets.only(
                    left: Dimensions.PADDING_SIZE_DEFAULT,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Total Business",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("Total orders",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("Completed orders",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("Net Revenue",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("Net Transferred",
                              style: poppinsBold.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("${vendortransactionModel!.vendorTotalAmount}",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("${vendortransactionModel!.totalOrders}",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("${vendortransactionModel!.completedOrders}",
                              style: poppinsRegular.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text("${vendortransactionModel!.vendorTotalAmount}",
                              style: poppinsBold.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                          SizedBox(
                            height: Dimensions.PADDING_SIZE_SMALL,
                          ),
                          Text(settledOrdersDisplay,
                              style: poppinsBold.copyWith(
                                  color: settledOrdersColor,
                                  fontSize: Dimensions.fontSizeDefault)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
