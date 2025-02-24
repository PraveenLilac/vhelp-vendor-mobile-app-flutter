
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/extentions.dart';

import '../../application/core/theme/colors.dart';
import '../../application/core/theme/text_styles.dart';
import '../../domain/core/failures/value_object/value_failure.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.hintText,
    this.fontStyle,
    this.onChanged,
    this.textInputType,
    this.controller,
    this.validator,
    this.trailing,
    this.readOnly,
    this.initialValue,
    this.fontSize,
    this.width,
    this.inputFormatters,
    this.trailingPosition,
    this.obscureText,
    this.backgroundColor,
    this.autovalidateMode,
    this.failure,
    this.onTap,
    this.prefixText,
    this.minLines = 1,
  });
  final String? hintText;
  final FontStyle? fontStyle;
  final void Function(String)? onChanged;
  final TextInputType? textInputType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Widget? trailing;

  final bool? readOnly;
  final String? initialValue;
  final double? fontSize;
  final double? width;
  final List<TextInputFormatter>? inputFormatters;
  final double? trailingPosition;
  final bool? obscureText;
  final Color? backgroundColor;
  final AutovalidateMode? autovalidateMode;
  final ValueFailure? failure;
  final VoidCallback? onTap;
  final String? prefixText;
  final int minLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 55,
          decoration: BoxDecoration(
            border: Border.all(width: 1,color: ColorResources.grey),
            // color: backgroundColor ?? ColorResources.lightGray,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              if (prefixText != null) ...[
                Positioned(
                  left: 16,
                  child: Text(
                    prefixText!,
                    style: font14W400.s16,
                  ),
                ),
              ],
              Padding(
                padding: EdgeInsets.only(
                  left: prefixText != null ? 32 : 16,
                ),
                child: SizedBox(
                  width: width ?? (context.getSize.width),
                  child: TextFormField(
                    onTap: onTap,
                    obscureText: obscureText ?? false,
                    inputFormatters: inputFormatters,
                    initialValue: initialValue,
                    readOnly: readOnly ?? false,
                    validator: validator,
                    controller: controller,
                    cursorColor: ColorResources.textColorLite,
                    style: caption.copyWith(fontSize: fontSize),
                    decoration: InputDecoration(
                      hintStyle: caption.copyWith(
                        color: ColorResources.grey,
                        fontStyle: fontStyle,
                        fontSize: fontSize,
                      ),
                      hintText: hintText,
                    ),

                    onChanged: onChanged,
                    keyboardType: textInputType,

                    // onTapOutside: (event) {
                    //   FocusScope.of(context).unfocus();
                    // },
                  ),
                ),
              ),
              if (trailing != null)
                Positioned(
                  right: 0,
                  child: trailing!,
                )
            ],
          ),
        ),
        if (autovalidateMode == AutovalidateMode.always && failure != null)
          const Gap(5),
        if (autovalidateMode == AutovalidateMode.always && failure != null)
          Row(
            children: [
              const Gap(10),
              Text(
                failure!.errorMsg,
                style: font12W500.s10.w400.red,
              ),
            ],
          ),
      ],
    );
  }
}
