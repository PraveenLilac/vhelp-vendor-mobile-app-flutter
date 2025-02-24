
import 'package:flutter/material.dart';
import 'colors.dart';
import 'diamentions.dart';

const baseTestStyle = TextStyle(fontFamily: 'Poppins');

TextStyle h1 = baseTestStyle.copyWith(
  fontSize: 32,
  fontWeight: FontWeight.w700,
);

TextStyle rubik27 = baseTestStyle.copyWith(
  fontSize: 27,
  fontWeight: FontWeight.w700,
);
TextStyle h2 = baseTestStyle.copyWith(
  fontSize: 24,
  fontWeight: FontWeight.w700,
);

TextStyle h3 = baseTestStyle.copyWith(
  fontSize: 18,
  fontWeight: FontWeight.w700,
);

TextStyle heading1 = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w700,
);

TextStyle heading2 = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w700,
);
TextStyle body1 = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w400,
);

TextStyle body2 = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
);
TextStyle rubik500 = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle rubik600 = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w600,
);

TextStyle body8 = baseTestStyle.copyWith(
  fontSize: 8,
  fontWeight: FontWeight.w400,
);
TextStyle subHeading = baseTestStyle.copyWith(
  fontSize: 10,
  fontWeight: FontWeight.w700,
);

TextStyle subText = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
);

//
TextStyle display = baseTestStyle.copyWith(
  fontSize: 40,
  fontWeight: FontWeight.w800,
);

// TextStyle h1 = GoogleFonts.inter(
//   fontSize: 60,
//   fontWeight: FontWeight.w500,
// );
// TextStyle h2 = GoogleFonts.inter(
//   fontSize: 30,
//   fontWeight: FontWeight.w500,
// );
// TextStyle h3 = GoogleFonts.inter(
//   fontSize: 24,
//   fontWeight: FontWeight.w700,
// );
TextStyle h4 = baseTestStyle.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w700,
);
TextStyle h5 = baseTestStyle.copyWith(
  fontSize: 20,
  fontWeight: FontWeight.w500,
);
TextStyle h6 = baseTestStyle.copyWith(
  fontSize: 18,
  fontWeight: FontWeight.w500,
);
TextStyle subHeading1 = baseTestStyle.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w600,
);
TextStyle subHeading2 = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w600,
);
TextStyle font14W500 = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w500,
);
TextStyle font12W500 = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle font14W400 = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w400,
);

TextStyle caption = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w400,
);
TextStyle captionMedium = baseTestStyle.copyWith(
  fontSize: 12,
  fontWeight: FontWeight.w500,
);
TextStyle buttonText = baseTestStyle.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w700,
);

TextStyle body1Medium = baseTestStyle.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w500,
);
TextStyle body1Medium600 = baseTestStyle.copyWith(
  fontSize: 16,
  fontWeight: FontWeight.w600,
);
TextStyle body2Medium = baseTestStyle.copyWith(
  fontSize: 14,
  fontWeight: FontWeight.w400,
);
// TextStyle body1 = baseTestStyle.copyWith(
//   fontSize: 16,
//   fontWeight: FontWeight.w400,
// );

// TextStyle body2 = baseTestStyle.copyWith(
//   fontSize: 14,
//   fontWeight: FontWeight.w400,
// );
TextStyle rubik = baseTestStyle.copyWith(
  fontSize: 25,
  fontWeight: FontWeight.w600,
);

const EdgeInsets pagePadding =
     EdgeInsets.symmetric(horizontal: paddingLarge, vertical: paddingXL);
const EdgeInsets pagePaddingXL = EdgeInsets.symmetric(horizontal: paddingXL);

extension TextStyleExtensions on TextStyle {
  TextStyle get primary => copyWith(color: ColorResources.primary);
  TextStyle get border => copyWith(color: ColorResources.BORDER);
  TextStyle get borderShade => copyWith(color: ColorResources.BORDER_SHADE);
  TextStyle get green => copyWith(color: ColorResources.GREEN);
  TextStyle get grey => copyWith(color: ColorResources.GREY);
  TextStyle get grey1 => copyWith(color: ColorResources.GREY1);
  TextStyle get grey2 => copyWith(color: ColorResources.GREY2);
  TextStyle get placeholder => copyWith(color: ColorResources.PLACEHOLDER);
  TextStyle get red => copyWith(color: ColorResources.RED);
  TextStyle get yellow => copyWith(color: ColorResources.YELLOW);
  TextStyle get orange => copyWith(color: ColorResources.orange);
  TextStyle get secondary => copyWith(color: ColorResources.secondary);
  TextStyle get text1 => copyWith(color: ColorResources.TEXT1);
  TextStyle get text2 => copyWith(color: ColorResources.TEXT2);
  TextStyle get blackgrey => copyWith(color: ColorResources.BLACKGREY);
  TextStyle get textColorLite => copyWith(color: ColorResources.textColorLite);
  TextStyle get textColor => copyWith(color: ColorResources.textColor);

  TextStyle get black => copyWith(color: ColorResources.black);

  TextStyle get white => copyWith(color: ColorResources.WHITE);
  TextStyle get s9 => copyWith(fontSize: 9.0);
  TextStyle get s10 => copyWith(fontSize: 10.0);
  TextStyle get s11 => copyWith(fontSize: 11.0);
  TextStyle get s12 => copyWith(fontSize: 12.0);
  TextStyle get s13 => copyWith(fontSize: 13.0);
  TextStyle get s14 => copyWith(fontSize: 14.0);
  TextStyle get s15 => copyWith(fontSize: 15.0);
  TextStyle get s16 => copyWith(fontSize: 16.0);
  TextStyle get s18 => copyWith(fontSize: 18.0);
  TextStyle get s20 => copyWith(fontSize: 20.0);
  TextStyle get s24 => copyWith(fontSize: 24.0);
  TextStyle get s25 => copyWith(fontSize: 25.0);
  TextStyle get s30 => copyWith(fontSize: 30.0);
  TextStyle get s90 => copyWith(fontSize: 90.0);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
}
