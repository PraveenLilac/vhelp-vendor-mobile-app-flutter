import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/extentions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/core/di/injection.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/bottom_nav_bar.dart';

import '../../application/core/route/app_route.dart';
import '../authentication/login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        final prefs = sl<SharedPreferences>();
        final token = prefs.getString('token');
        if (token != null && token.isNotEmpty) {
          CustomNavigator.navigate(MaidDashboardScreen());
        } else {
          CustomNavigator.navigate(const LoginScreen());
        }
      }
    });
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (mounted) {
    //     context
    //         .read<ProfileBloc>()
    //         .add(const ProfileEvent.fetchLoggedVendorDetails());
    //   }
    // });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final height = context.getSize.height * 0.5 - 37.5;
    final width = context.getSize.width * 0.5 - 40;
    super.build(context);
    return Scaffold(
      body: Center(
        child: SizedBox(
            height: height,
            width: width,
            child: Image.asset(
              'assets/icons/vhelp.png',
            )),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
