import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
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
  final Key? key;
  final GlobalKey<ScaffoldState> scaffoldKey;

  RestHomePage({this.key, required this.scaffoldKey}) : super(key: key);
  @override
  _RestHomePageState createState() => _RestHomePageState();
}

class _RestHomePageState extends State<RestHomePage>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  final HomeBlocBloc homeBloc = HomeBlocBloc();
  late TabController tabController;
  MyOrdersModel pending = MyOrdersModel(status: "pending");
  MyOrdersModel progress = MyOrdersModel(status: "progress");
  MyOrdersModel completed = MyOrdersModel(status: "completed");
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    homeBloc.add(const HomeBlocEvent.loadHomeData());
  }

  final vendor = VendorData(
    logoUrl: 'https://via.placeholder.com/150',
    vendorName: "John Doe",
    email: "john@example.com",
    id: "vendor_123",
  );
  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider(
      create: (_) => homeBloc,
      child: Scaffold(
        key: _scaffoldKey,
        drawer: DrawerScreen(
          vendor: vendor,
        ),
        backgroundColor: Colors.grey[50],
        body: BlocBuilder<HomeBlocBloc, HomeBlocState>(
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
                  child: RestDashActive()), // Empty active widget
              itemNormalColor: Theme.of(context).scaffoldBackgroundColor,
              itemSelectedColor: Colors.teal,
              tabBarBackgroundColor: Theme.of(context).scaffoldBackgroundColor,

              tabIcons: [
                MaidDashCard(
                  isSelected: state.tabIndex == 0,
                  title: '10' ?? "0",
                  subtitle: 'New',
                ),
                MaidDashCard(
                  isSelected: state.tabIndex == 1,
                  title: '5' ?? "0",
                  subtitle: 'Pending',
                ),
                MaidDashCard(
                  isSelected: state.tabIndex == 2,
                  title: '2' ?? "0",
                  subtitle: 'Ready',
                ),
                MaidDashCard(
                  isSelected: state.tabIndex == 3,
                  title: '6' ?? "0",
                  subtitle: 'Delivered',
                ),
              ],
              pages: [
                NewWidget(
                  scrollController: ScrollController(),
                  scrollPhysics: const AlwaysScrollableScrollPhysics(),
                ),
                PendingWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics()),
                ProgressWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics()),
                CompletedWidget(
                    scrollController: ScrollController(),
                    scrollPhysics: const NeverScrollableScrollPhysics()),
              ],

              floating: false,
              snapping: false,
              pinning: true,
              onTap: (value) {
                homeBloc.add(HomeBlocEvent.changeTabIndex(value));
              },
            );
          },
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
