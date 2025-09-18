import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter/services.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType inputType;
  final TextInputAction inputAction;
  final bool isPassword;
  final Function(String)? onChanged;
  final Function()? onTap;
  final Function onSubmit;
  final bool isEnabled;
  final int maxLines;
  final TextCapitalization capitalization;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final double prefixSize;
  final bool divider;
  final TextAlign textAlign;
  final bool isAmount;
  final bool isNumber;
  final bool showTitle;
  final bool? isDescription;
  final FormFieldValidator<String>? validator;
  final int? maxLength; // New property for character limit

  const CustomTextField({
    this.hintText = 'Write something...',
    required this.controller,
    this.focusNode,
    this.nextFocus,
    this.validator,
    this.isEnabled = true,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.maxLines = 1,
    required this.onSubmit,
    this.onChanged,
    this.prefixIcon,
    this.capitalization = TextCapitalization.none,
    this.isPassword = false,
    this.prefixSize = 10.0,
    this.divider = false,
    this.textAlign = TextAlign.start,
    this.isAmount = false,
    this.isNumber = false,
    this.showTitle = false,
    this.suffixIcon, this.isDescription, this.onTap,
    this.maxLength, // Default to 100 characters
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.showTitle
            ? Text(widget.hintText,
            style:
            poppinsRegular.copyWith(fontSize: Dimensions.fontSizeSmall))
            : SizedBox(),
        SizedBox(
            height: widget.showTitle ? Dimensions.PADDING_SIZE_EXTRA_SMALL : 0),
        TextFormField(
          onTap: widget.onTap,
          validator: widget.validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          maxLines: widget.isDescription == true ? 6 : widget.maxLines,
          controller: widget.controller,
          focusNode: widget.focusNode,
          textAlign: widget.textAlign,
          style: poppinsRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
          textInputAction: widget.nextFocus == null
              ? TextInputAction.done
              : widget.inputAction,
          keyboardType:
          widget.isAmount ? TextInputType.number : widget.inputType,
          cursorColor: Theme.of(context).secondaryHeaderColor,
          textCapitalization: widget.capitalization,
          enabled: widget.isEnabled,
          autofocus: false,
          obscureText: widget.isPassword ? _obscureText : false,
          inputFormatters: [
            if (widget.inputType == TextInputType.phone)
              FilteringTextInputFormatter.allow(RegExp('[0-9]')),
            if (widget.isAmount)
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            if (widget.isNumber)
              FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
            LengthLimitingTextInputFormatter(widget.maxLength), // Added here
          ],
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 17, horizontal: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
              borderSide: BorderSide(
                  style: BorderStyle.solid, width: 0.5, color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
              borderSide: BorderSide(
                  style: BorderStyle.solid,
                  width: 0.5,
                  color: Theme.of(context).secondaryHeaderColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
              borderSide: BorderSide(
                  style: BorderStyle.solid, width: 0.5, color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
              borderSide: BorderSide(
                  style: BorderStyle.solid, width: 0.5, color: Colors.red),
            ),
            isDense: true,
            hintText: widget.hintText,
            fillColor: Theme.of(context).cardColor,
            hintStyle: poppinsRegular.copyWith(
                fontSize: Dimensions.fontSizeDefault,
                color: Theme.of(context).hintColor),
            filled: true,
            suffixIcon: widget.isPassword
                ? IconButton(
              icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Theme.of(context).hintColor.withOpacity(0.3)),
              onPressed: _toggle,
            )
                : widget.suffixIcon,
          ),
          onSaved: (text) {
            widget.nextFocus != null
                ? FocusScope.of(context).requestFocus(widget.nextFocus)
                : widget.onSubmit != null
                ? widget.onSubmit(text)
                : null;
          },
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
