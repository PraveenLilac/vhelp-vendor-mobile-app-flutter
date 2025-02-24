
import '../../../application/core/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'colors.dart';
import 'diamentions.dart';


class AppTheme {
  static ThemeData get themeData => ThemeData(
        scaffoldBackgroundColor: ColorResources.secondary,
        appBarTheme: const AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
          ),
        ),
        tabBarTheme: TabBarTheme(
          // overlayColor: const WidgetStatePropertyAll(
          //   ColorResources.secondary,
          // ),
          tabAlignment: TabAlignment.fill,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelStyle: font14W500.w600.secondary,
          unselectedLabelStyle: font14W400.textColorLite,

          indicator: BoxDecoration(
            color: ColorResources.primary,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        //brightness: Brightness.light,
        inputDecorationTheme:
            const InputDecorationTheme(border: InputBorder.none),
        fontFamily: 'Rubik',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(
              fontSize: 20.0,
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.w400,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(paddingSmall),
            ),
            minimumSize: const Size(padding, 58),
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
        ),
        //sliderTheme:SliderTheme(data: data, child: child),
        useMaterial3: true,
        platform: TargetPlatform.iOS,
        colorScheme: const ColorScheme.light(primary: Colors.white),
      );

  static ButtonStyle get shrinkedButton => TextButton.styleFrom(
      minimumSize: const Size(0, 0),
      padding: EdgeInsets.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap);

  static PinTheme get defaultPinTheme => PinTheme(
        // width: 70,
        // height: 70,
        margin: const EdgeInsets.all(1),
        textStyle: const TextStyle(
            fontSize: 20,
            color: ColorResources.textColor,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600),
        decoration: BoxDecoration(
          color: ColorResources.secondary,
          border: Border.all(
            color: ColorResources.secondary,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
      );

  static PinTheme get focusedPinTheme => defaultPinTheme.copyDecorationWith(
        border: Border.all(color: ColorResources.secondary),
        borderRadius: BorderRadius.circular(16),
      );

  static PinTheme get submittedPinTheme => defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration?.copyWith(
          color: ColorResources.secondary,
        ),
      );
}
