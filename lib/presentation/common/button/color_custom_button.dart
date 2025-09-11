import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class CustomButtonColor extends StatelessWidget {
  final Function()? onPressed;
  final String buttonText;
  final bool transparent;
  final EdgeInsets margin;
  final double height;
  final double? width;
  final double? fontSize;
  final double radius;
  final IconData? icon;
  final bool? borderside;
  final bool? side;
  final bool? isWhiteBackground;
  final bool? week;
  final bool? disabled;
  final Color? buttonColor;
  final bool? isBorder;

  CustomButtonColor(
      {this.onPressed,
      required this.buttonText,
      this.transparent = false,
      required this.margin,
      required this.height,
      this.width,
      this.fontSize,
      this.radius = 5,
      this.icon,
      this.borderside = false,
      this.isWhiteBackground = false,
      this.week = false,
      this.disabled,
      this.side,
      this.buttonColor,
      this.isBorder = true,});

  @override
  Widget build(BuildContext context) {
    final ButtonStyle _flatButtonStyle = TextButton.styleFrom(
      backgroundColor: onPressed == null
          ? Theme.of(context).disabledColor
          : isWhiteBackground == true
              ? Theme.of(context).cardColor
              : transparent
                  ? buttonColor ?? AppColors.tealvhelp
                  : Colors.white,
      minimumSize: Size(width ?? Dimensions.WEB_MAX_WIDTH, height),
      padding: EdgeInsets.zero,
      side: borderside == true
          ? BorderSide(width: 0.5, color: Theme.of(context).hintColor)
          : BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );

    return SizedBox(
      width: width ?? Dimensions.WEB_MAX_WIDTH,
      child: Padding(
        padding: margin,
        child: TextButton(
          onPressed: disabled == true ? null : onPressed,
          style: _flatButtonStyle,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null)
                Padding(
                  padding: EdgeInsets.only(
                      right: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                  child: Icon(
                    icon,
                    color: transparent
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).cardColor,
                  ),
                ),
              Text(
                buttonText,
                textAlign: TextAlign.center,
                style: week == true
                    ? poppinsMedium.copyWith(
                        color: side == true
                            ? Colors.grey
                            : isWhiteBackground == true
                                ? Theme.of(context).shadowColor
                                : transparent
                                    ? Theme.of(context).cardColor
                                    : Theme.of(context).cardColor,
                        fontSize: fontSize ?? Dimensions.fontSizeLarge,
                      )
                    : poppinsBold.copyWith(
                        color: isWhiteBackground == true
                            ? Theme.of(context).shadowColor
                            : transparent
                                ? Theme.of(context).cardColor
                                : Theme.of(context).cardColor,
                        fontSize: fontSize ?? Dimensions.fontSizeLarge,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
