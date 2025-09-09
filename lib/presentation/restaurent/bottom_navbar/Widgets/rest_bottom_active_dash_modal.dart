import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';



class RestDashModal extends StatelessWidget {
  const RestDashModal({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10))),
      height: width/2.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Do you want to Exit ?",
            style: poppinsBold.copyWith(
                fontSize: Dimensions.fontSizeLarge),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            width: 300,
            child: Text(
              "This operation cant be undone if you have choosed ! select your best choice",
              textAlign: TextAlign.center,
              style: poppinsRegular.copyWith(
                  fontSize: Dimensions.fontSizeDefault),
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "No",
                      style: poppinsBold.copyWith(
                          color: Theme.of(context).cardColor,
                          fontSize: Dimensions.fontSizeDefault),
                    ),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        elevation: 0,
                        surfaceTintColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2))),
                  )),
              SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    exit(0);
                  },
                  child: Text(
                    "Yes",
                    style: poppinsBold.copyWith(
                        color: Theme.of(context).cardColor,
                        fontSize: Dimensions.fontSizeDefault),
                  ),
                  style: ElevatedButton.styleFrom(
                      elevation: 0,
                      surfaceTintColor: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(2)),
                      backgroundColor: Theme.of(context).primaryColor
                    // primary: Theme.of(context).primaryColor
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
