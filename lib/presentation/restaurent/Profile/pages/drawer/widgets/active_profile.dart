import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class ActiveProfile extends StatefulWidget {
  final DeliveryPartnerModel staffdetails;
  ActiveProfile({super.key, required this.staffdetails});

  @override
  State<ActiveProfile> createState() => _ActiveProfileState();
}

class _ActiveProfileState extends State<ActiveProfile> {
  bool isSwitchedOn = false;

  @override
  void initState() {
    super.initState();
    // Initialize switch state based on staff availability status
    isSwitchedOn = widget.staffdetails.availableStatus?.toLowerCase() == 'available';
  }

  void toggleSwitch(bool value) {
    setState(() {
      isSwitchedOn = value;
    });

    // Optional: You can add any local logic here like showing a snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            isSwitchedOn ? 'Staff is now active' : 'Staff is now inactive'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CardContainer(
      color: Theme.of(context).cardColor,
      radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Dimensions.PADDING_SIZE_DEFAULT,
            vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Active',
                style: poppinsRegular.copyWith(
                    color: Color(0xff001942),
                    fontSize: Dimensions.fontSizeDefault)),
            Material(
              type: MaterialType.transparency,
              child: Theme(
                data: ThemeData(useMaterial3: false),
                child: Switch(
                  activeColor: Theme.of(context).cardColor,
                  inactiveTrackColor: AppColors.anotherGreen,
                  activeTrackColor: Theme.of(context).secondaryHeaderColor,
                  inactiveThumbColor: Colors.white,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: isSwitchedOn,
                  onChanged: toggleSwitch,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
