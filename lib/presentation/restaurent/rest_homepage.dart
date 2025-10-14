import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';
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
            builder: (context, homeBlocState) {
              if (homeBlocState.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              return BlocBuilder<HomeDataBloc, HomeDataState>(
                builder: (context, homeDataState) {
                  // Debug: Print the status
                  debugPrint(
                      "🔍 Order Counts Status: ${homeDataState.orderCountsStatus}");
                  debugPrint(
                      "🔍 Order Counts Data: ${homeDataState.orderCountData?.data?.notifications}");

                  // Get order counts data
                  final orderCounts = homeDataState.orderCountData?.data;
                  final isLoading =
                      homeDataState.orderCountsStatus == OrderCount.loading ||
                          homeDataState.orderCountsStatus == OrderCount.initial;
                  final isSuccess =
                      homeDataState.orderCountsStatus == OrderCount.success;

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
                    tabIcons: [
                      DashCard(
                        index: 0,
                        title: (orderCounts?.notifications ?? 0).toString(),
                        subtitle: 'New',
                      ),
                      DashCard(
                        index: 1,
                        title: (orderCounts?.pending ?? 0).toString(),
                        subtitle: 'Pending',
                      ),
                      DashCard(
                        index: 2,
                        title: (orderCounts?.progress ?? 0).toString(),
                        subtitle: 'Ready',
                      ),
                      DashCard(
                        index: 3,
                        title: (orderCounts?.delivered ?? 0).toString(),
                        subtitle: 'Delivered',
                      ),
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
                      if (value == 1) {
                        context
                            .read<HomeDataBloc>()
                            .add(const GetVendorMyOrders(
                              status: 'pending',
                            ));
                      } else if (value == 2) {
                        context
                            .read<HomeDataBloc>()
                            .add(const GetVendorMyOrders(
                              status: 'ready_for_pickup',
                            ));
                      } else if (value == 3) {
                        context
                            .read<HomeDataBloc>()
                            .add(const GetVendorMyOrders(
                              status: 'completed',
                            ));
                      }
                    },
                  );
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

Widget _buildShimmerCard(BuildContext context, String subtitle) {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 40,
          height: 24,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    ),
  );
}
