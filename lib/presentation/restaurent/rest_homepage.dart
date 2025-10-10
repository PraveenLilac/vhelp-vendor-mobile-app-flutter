import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/drawer_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/rest_order_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/drawer_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/app_bar_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/completed_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/dash_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/new_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/pending_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/progress_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/rest_dashcard.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/tabbar/tabbar_widget.dart';

class RestHomePage extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const RestHomePage({super.key, required this.scaffoldKey});

  @override
  State<RestHomePage> createState() => _RestHomePageState();
}

class _RestHomePageState extends State<RestHomePage>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  late final HomeBlocBloc homeBloc;
  late TabController tabController;

  MyOrdersModel pending = MyOrdersModel(status: "pending");
  MyOrdersModel progress = MyOrdersModel(status: "progress");
  MyOrdersModel completed = MyOrdersModel(status: "completed");

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final vendor = VendorData(
    logoUrl: 'https://via.placeholder.com/150',
    vendorName: "John Doe",
    email: "john@example.com",
    id: "vendor_123",
  );

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    homeBloc = HomeBlocBloc()..add(const HomeBlocEvent.loadHomeData());
    // context.read<HomeDataBloc>().add(GetVendorNotifications(
    //       serviceCode: context
    //               .read<ProfileBloc>()
    //               .state
    //               .loggedVendorDetails
    //               ?.service
    //               ?.slug ??
    //           '',
    //     ));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider.value(
      value: homeBloc,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: DrawerScreen(),
        backgroundColor: Colors.grey[50],
        body: MultiBlocListener(
          listeners: [
            BlocListener<HomeBlocBloc, HomeBlocState>(
              listenWhen: (prev, curr) => prev.tabIndex != curr.tabIndex,
              listener: (context, state) {
                debugPrint("✅ tabIndex changed → ${state.tabIndex}");
              },
            ),
          ],
          child: BlocBuilder<HomeBlocBloc, HomeBlocState>(
            builder: (context, state) {
              if (state.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              return RoundedTabbarWidget(
                scrolls: ScrollController(),
                heightappbar: 10.0,
                appbars: AppBarWidget(
                  title: "Rest Home Page",
                  scaffoldKey: _scaffoldKey,
                ),
                active: EntryAnimation(
                  screenKey: 'screenKey',
                  delay: const Duration(milliseconds: 200),
                  child: const RestDashActive(),
                ),
                itemNormalColor: Theme.of(context).scaffoldBackgroundColor,
                itemSelectedColor: Colors.teal,
                tabBarBackgroundColor:
                    Theme.of(context).scaffoldBackgroundColor,
                tabIcons: const [
                  DashCard(index: 0, title: "10", subtitle: 'New'),
                  DashCard(index: 1, title: "5", subtitle: 'Pending'),
                  DashCard(index: 2, title: "2", subtitle: 'Ready'),
                  DashCard(index: 3, title: "6", subtitle: 'Delivered'),
                ],
                bottomWidget: const SizedBox(
                  height: 23,
                ),
                pages: [
                  NewWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const AlwaysScrollableScrollPhysics(),
                  ),
                  PendingWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics(),
                  ),
                  ProgressWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics(),
                  ),
                  CompletedWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics(),
                  ),
                ],
                floating: false,
                snapping: false,
                pinning: true,
                onTap: (value) {
                  debugPrint("📌 onTap called with value: $value");
                  context
                      .read<HomeBlocBloc>()
                      .add(HomeBlocEvent.changeTabIndex(value));
                },
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    tabController.dispose();
    homeBloc.close();
    super.dispose();
  }
}
