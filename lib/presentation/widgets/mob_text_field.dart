import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../application/core/theme/text_styles.dart';
import '../../application/core/utils/dimensions.dart';

class MobTextField extends StatefulWidget {
  const MobTextField({
    super.key,
    // required this.store,
    this.fillColor,
    this.initialCountryCode,
    this.initialValue,
    this.onChanged,
    this.controller,
  });

  // final dynamic store;
  final Color? fillColor;
  final String? initialCountryCode;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  @override
  State<MobTextField> createState() => _MobTextFieldState();
}

class _MobTextFieldState extends State<MobTextField> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          // height: 55,
          // decoration: BoxDecoration(
          //   color: widget.fillColor ?? Colors.transparent,
          //   borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
          //   border: Border.all(color: Colors.grey, width: 0.5),
          // ),
          child: Center(
            child: IntlPhoneField(
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              initialCountryCode: widget.initialCountryCode ?? 'AE',
              initialValue: widget.initialValue,
              controller: widget.controller,
              countries:
                  countries.where((country) => country.code == 'AE').toList(),
              onChanged: (value) {
                if (widget.onChanged != null) {
                  final sanitized =
                      value.completeNumber.replaceAll('+', '').trim();
                  widget.onChanged!(sanitized);
                }
              },
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              pickerDialogStyle:
                  PickerDialogStyle(backgroundColor: Colors.white),
              decoration: InputDecoration(
                counterText: '',
                hintText: "Mobile Number",
                hintStyle: caption.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).hintColor),
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                    width: 1,
                  ),
                  borderRadius:
                      BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                contentPadding: EdgeInsets.only(top: 12),
              ),
              style: caption.copyWith(
                  fontSize: Dimensions.fontSizeDefault,
                  color: Theme.of(context).shadowColor),
              dropdownTextStyle:
                  caption.copyWith(color: Theme.of(context).shadowColor),
              autovalidateMode: AutovalidateMode.disabled,
              dropdownIconPosition: IconPosition.trailing,
              showCountryFlag: false,
              dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded),
              flagsButtonPadding: EdgeInsets.only(left: 36),
            ),
          ),
        ),
        FractionalTranslation(
          translation: Offset(1, 1),
          child: SvgPicture.asset("assets/icons/smartphone.svg"),
        ),
        // Positioned(
        //   left: 18,
        //   top: 0,
        //   bottom: 0,
        //   child: SvgPicture.asset("$assets_icons_url" "smartphone.svg"),
        // ),
        // Positioned(
        //   left: 81.w,
        //   top: 10.h,
        //   bottom: 10.h,
        //   child: const VerticalDivider(
        //     color: AppColors.lightGrey,
        //   ),
        // ),
      ],
    );
  }
}
