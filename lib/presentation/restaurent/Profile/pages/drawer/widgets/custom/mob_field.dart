import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart' as intl_phone;
import 'package:phone_numbers_parser/phone_numbers_parser.dart' as parser;

import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';



class MobTextField extends StatefulWidget {
  const MobTextField({
    super.key,
    this.fillColor,
    this.initialCountryCode,
    this.initialValue,
    this.onPhoneChanged,
  });

  final Color? fillColor;
  final String? initialCountryCode;
  final String? initialValue;
  final Function(intl_phone.PhoneNumber)? onPhoneChanged;

  @override
  State<MobTextField> createState() => _MobTextFieldState();
}

class _MobTextFieldState extends State<MobTextField> {
  intl_phone.PhoneNumber? currentPhoneNumber;
  bool isValid = false;

  bool validateMob(String value) {
    try {
      final parser.PhoneNumber parsedNumber = parser.PhoneNumber.parse(value);
      return parsedNumber.validate(type: parser.PhoneNumberType.mobile);
    } catch (e) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          child: Center(
            child: IntlPhoneField(
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              initialCountryCode: widget.initialCountryCode ?? 'AE',
              initialValue: widget.initialValue,
              
              countries: countries
                  .where((country) => country.code == 'AE')
                  .toList(),
              onChanged: (value) {
                setState(() {
                  currentPhoneNumber = value;
                  isValid = validateMob(value.completeNumber);
                });
                
                widget.onPhoneChanged?.call(value);
                
                if (isValid) {
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              pickerDialogStyle: PickerDialogStyle(backgroundColor: Colors.white),
              decoration: InputDecoration(
                counterText: '',
                hintText: "Mobile Number",
                hintStyle: poppinsRegular.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).hintColor),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 0.5),
                  borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
                ),
                contentPadding: EdgeInsets.only(top: 12),
              ),
              
              style: poppinsRegular.copyWith(
                  fontSize: Dimensions.fontSizeDefault,
                  color: Theme.of(context).shadowColor),
              dropdownTextStyle: poppinsRegular.copyWith(
                  fontSize: Dimensions.fontSizeDefault,
                  color: Theme.of(context).shadowColor),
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
          child: SvgPicture.asset(Images.smartphone),
        ),
      ],
    );
  }

}

extension on parser.PhoneNumber {
  bool validate({required parser.PhoneNumberType type}) {
    // TODO: Implement actual validation logic or remove this extension if not needed.
    return false;
  }
}