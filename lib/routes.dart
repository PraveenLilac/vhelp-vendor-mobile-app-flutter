import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:vhelp_vendor_mobile_app_flutter/view/home/home_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/view/login_screen/login_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/view/splash_screen/splash_screen.dart';
import 'core/route_logger.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
    initialLocation: '/',
    observers: [RouteLogger()],
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
    ]
);
