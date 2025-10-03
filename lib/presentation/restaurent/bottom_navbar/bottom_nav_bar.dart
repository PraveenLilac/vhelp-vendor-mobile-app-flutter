import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/rest_category.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/rest_profile.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/Widgets/rest_bottom_active.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/Widgets/rest_bottom_active_bottom_center.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/Widgets/rest_bottom_active_dash_modal.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/notification/notification.dart';

import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/rest_homepage.dart';

class MaidDashboardScreen extends StatefulWidget {
  @override
  State<MaidDashboardScreen> createState() => _MaidDashboardScreenState();
}

class _MaidDashboardScreenState extends State<MaidDashboardScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      RestHomePage(scaffoldKey: scaffoldKey),
      const RestCategoryScreen(),
      // RestHomePage(key: scaffoldKey),
      const NotificationScreen(),
      RestProfileScreen(),
      // MaidCategoryScreen(onHomeScreenToggle: () {
      //   context.read<HomeBlocBloc>().add(const HomeBlocEvent.changeTabIndex(0));
      // }),
      // SelectedZonesScreen(
      //   onHomeScreenToggle: () {
      //     context.read<HomeBlocBloc>().add(const HomeBlocEvent.changeTabIndex(0));
      //   },
      //   homeScreen: true,
      // ),
      // NotificationScreen(onHomeScreenToggle: () {
      //   context.read<HomeBlocBloc>().add(const HomeBlocEvent.changeTabIndex(0));
      // }),
      // MaidProfileScreen(
      //   isMaid: true,
      //   onHomeScreenToggle: () {
      //     context.read<HomeBlocBloc>().add(const HomeBlocEvent.changeTabIndex(0));
      //   },
      // ),
    ];
    // Trigger vendor details fetch on app home load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context
            .read<ProfileBloc>()
            .add(const ProfileEvent.fetchLoggedVendorDetails());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        return showBottomSheet(context);
      },
      child: BlocBuilder<HomeBlocBloc, HomeBlocState>(
        builder: (context, state) {
          return Scaffold(
            key: scaffoldKey,
            // drawer: DrawerScreen(isMaid: true),
            body: pages[state.tabIndex],
            bottomNavigationBar: Container(
              height: 90,
              decoration: BoxDecoration(
                color: AppColors.tealvhelp, // Matching your teal color
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: BlocBuilder<HomeBlocBloc, HomeBlocState>(
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Home
                      RestBottomActive(
                        index: 0,
                        dashname: "Home",
                        filledIcon: Images.homefill,
                        unfilledIcon:
                            Images.homeout, // Replace with your Images.homeout
                        onTap: () => context
                            .read<HomeBlocBloc>()
                            .add(const HomeBlocEvent.changeTabIndex(0)),
                      ),
                      // Category
                      RestBottomActive(
                        index: 1,
                        dashname: "Category",
                        filledIcon: Images.catfill,
                        unfilledIcon:
                            Images.catout, // Replace with your Images.catout
                        onTap: () => context
                            .read<HomeBlocBloc>()
                            .add(const HomeBlocEvent.changeTabIndex(1)),
                      ),
                      // Center Item (Clock/Check)
                      // RestBottomCenter(
                      //   index: 2,
                      //   onTap: () => context
                      //       .read<HomeBlocBloc>()
                      //       .add(const HomeBlocEvent.changeTabIndex(2)),
                      // ),
                      // Notification
                      RestBottomActive(
                        index: 2,
                        dashname: "Notification",
                        filledIcon: Images.notfill,
                        unfilledIcon:
                            Images.notout, // Replace with your Images.notout
                        onTap: () => context
                            .read<HomeBlocBloc>()
                            .add(const HomeBlocEvent.changeTabIndex(2)),
                      ),
                      // Account
                      RestBottomActive(
                        index: 3,
                        dashname: "Account",
                        filledIcon: Images.profill,
                        unfilledIcon:
                            Images.proout, // Replace with your Images.proout
                        onTap: () => context
                            .read<HomeBlocBloc>()
                            .add(const HomeBlocEvent.changeTabIndex(3)),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext ctx) {
        return RestDashModal();
      },
    );
  }
}
