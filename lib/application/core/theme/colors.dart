// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

class ColorResources {
  static const Color teal = Color(0xff208C9A);
  static const Color grey = Color(0xffB0B0B0);
  static const Color lightGreen = Color(0xff20D29B);
  static const Color priceColor = Color(0xff393048);
  static const Color green = Color(0xff14862D);
  static const Color red = Color(0xffFF6060);
  static const Color yellow = Color(0xffFFF6C9);
  static const Color black = Color(0xff393048);
  static const Color lightTeal = Color(0xff4CA1A3);
  static const Color lightGrey = Color(0xffE0E0E0);
  static const Color bgGrey = Color(0xffF8F8FA);
  static const Color barelyGrey = Color(0xffEDEDED);
  static const Color intro = Color(0xff007C8C);
  static const Color anotherGreen = Color(0xff00CB8D);
  static const Color text = Color(0xff001942);
  static const Color white = Color(0xffffffff);
  static const Color homeScreenBlue=Color(0xffA6DEE4);
  static const Color searchBarColor=Color(0xffCFEDF0);
  static const primary = Color(0xff632DDD);
  static const secondary = Colors.white;
  static const lightGray = Color(0xffF7F7F7);
  static const textColorLite = Color(0xff59516B);
  static const textColor = Color(0xff211639);

  static const dark = Color(0xff211639);

  static const Color PRIMARY = Color(0xff632DDD);
  static const Color GREY1 = Color(0xff777aae);
  static const Color SECONDARY = Color(0xffff1b6f);
  static const Color GREY2 = Color(0xffbcbedb);
  static const Color GREY3 = Color(0xffd9dae4);
  static const Color GREY4 = Color(0xfff2f2f2);
  static const Color GREY5 = Color(0xfff6f6f6);
  static const Color grey6 = Color(0xffd9d9d9);
  static const Color baseColor = Color.fromARGB(169, 217, 218, 228);
  // static const Color GREY7 = Color(0xffd9d9d9);
  static const Color tabBarGrey = Color(0xFFD9D9D9);
  static const Color chatblue = Color(0xffccf1f6);
  static const Color orange = Color(0xFFDEDF55);
  static const Color GREEN = Color(0xff1cc02d);
  static const Color RED = Color(0xffFF6157);
  static const Color YELLOW = Color(0xffefba00);
  static const Color WHITE = Colors.white;
  static const Color BLACKGREY = Color(0xff686868);

//to remove
  static const shadowCommon = [BoxShadow(blurRadius: 25, color: shadowColor)];

  static const Color BORDER = GREY2;
  //Color(0xFFE7E7E7);
  static const Color PLACEHOLDER = Color.fromARGB(255, 28, 16, 16);
  static const Color TEXT1 = Color(0xFF2F4858);
  static const Color TEXT2 = Color(0xFF334B77);

  static const Color cardrejectColor = Color(0xffffd2d2);
  static const Color cardRecivedColor = Color(0xffd2f2d5);

  static const Color GREY = Color(0xFF939393);

  static const Color shadowColor = Color(0xFFEEF3FA);

  // static const Color WHITE = Colors.white;

  static const Color BORDER_SHADE = Color(0xFFF6F6F6);

  static const Color BLUE = Color(0xFF0348CF);
  static const Color CHART_BOOKING = Color(0xFF52ABFD);
  static const Color CHART_REVENUE = Color(0xFF1BC9CD);
  static const Color LAVENDER = Color(0xFF703EC2);

  static const Color CHART_HOLD = Color(0xFFFFBD5A);
  static const Color CHART_CANCEL = Color(0xFFDB0000);

  static Color hexToColor(String code) {
    return Color(int.parse(code.substring(1, 7), radix: 16) + 0xFF000000);
  }

  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.isEmpty) {
      return const Color(0xFF252525);
    } else {
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    }
  }

  static BoxShadow optionsShadow = const BoxShadow(
    // blurRadius: 10,
    color: Color.fromRGBO(0, 0, 0, 0.1),
    offset: Offset(0, 4),
    spreadRadius: 10,
  );

  static LinearGradient npGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF652D92),
      Color(0xFF2E3192),
      Color(0xFF2353A8),
      Color(0xFF0D95D5),
    ],
    stops: [0, 0.31, 0.67, 0.93],
  );

  static LinearGradient vediothumbnailGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.black.withOpacity(0),
      Colors.black.withOpacity(30.38),
      Colors.black.withOpacity(100),
    ],
    stops: const [0.31, 0.67, 0.93],
  );

  static LinearGradient brandGradient = const LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color(0xfff49b1a),
      Color(0xffff7b39),
      Color(0xffff4e52),
      Color(0xfff80080),
      Color(0xffac018b),
      Color(0xff810090),
    ],
    // stops: [0, 0.31, 0.67, 0.93],
  );
  static LinearGradient splashgradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xffff1b6f), Color(0xffff5c4a), Color(0xff141e3c)],
    // stops: [0, 0.31, 0.67, 0.93],
  );

  // colors: [Color(0xffff1b6f), Color(0xffff5c4a), Color(0xff141e3c)],
  static LinearGradient darkblueGradient = const LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color(0xff141e3c), Color(0x00141e3c),
      // Color(0x00141e3c),
    ],
    // stops: [10, 12, 5, 8],
  );

// LinearGradient(
//               colors: [Colors.blue, Colors.purple],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
  static final ThemeData datePickerTheme = ThemeData(
    colorScheme: const ColorScheme.light(
      primary: PRIMARY,
      brightness: Brightness.light,
      onPrimary: WHITE,
      surface: WHITE,
      onSurface: black,
      onBackground: WHITE,
      secondary: PRIMARY,
    ),
    buttonTheme: const ButtonThemeData(
      textTheme: ButtonTextTheme.primary,
    ),
    textTheme: const TextTheme(
        //  subtitle1: subHeading1.primary,
        ),
  );
}
