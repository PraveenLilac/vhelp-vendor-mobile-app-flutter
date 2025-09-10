import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Widget? prefix; // Change prefix type to Widget?
  final Function(String)? onChanged;

  const CustomSearchField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.prefix,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CardContainer(
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: poppinsRegular.copyWith(
          color: Theme.of(context).shadowColor,
          fontSize: Dimensions.fontSizeDefault,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: poppinsRegular.copyWith(
            color: Theme.of(context).hintColor,
            fontSize: Dimensions.fontSizeDefault,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            child: prefix,
          ), // Correctly assign the prefix widget
          filled: true,
          fillColor: Theme.of(context).cardColor,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: Dimensions.PADDING_SIZE_DEFAULT),
        ),
      ),
    );
  }
}
