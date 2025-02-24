import 'package:flutter/material.dart';
import '../app_details.dart';

class CustomNavigator {
  static navigate(Widget screen) {
    Navigator.push(
      AppDetails.globalNavigatorKey.currentContext!,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  static navigateAndRemoveUntil(Widget screen) {
    Navigator.pushAndRemoveUntil(
      AppDetails.globalNavigatorKey.currentContext!,
      MaterialPageRoute(builder: (_) => screen),
      (route) => false,
    );
  }
}

// final router = GoRouter(
//   routes: [
//     GoRoute(
//       path: '/',
//       builder: (_, __) => const SplashScreen(),
//       routes: [
//         GoRoute(
//           path: 'details',
//           builder: (_, __) => Scaffold(
//             appBar: AppBar(title: const Text('Details Screen')),
//           ),
//         ),
//       ],
//     ),
//   ],
// );
