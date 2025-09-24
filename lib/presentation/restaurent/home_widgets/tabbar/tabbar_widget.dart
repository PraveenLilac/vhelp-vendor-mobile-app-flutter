import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';

class RoundedTabbarWidget extends StatefulWidget {
  final ScrollController? scrolls;
  final Function(int) onTap;
  final ScrollPhysics? scrollPhysics;
  final bool? notHome;
  final List<Widget>? pages;
  final List<Widget> tabIcons;
  final bool? pinning;
  final bool? progress;
  final Widget? appbars;
  final Widget? active;
  final double heightappbar;
  final bool? floating;
  final bool? snapping;
  final Color? itemNormalColor;
  final Color? itemSelectedColor;
  final Color? tabBarBackgroundColor;
  final SizedBox? bottomWidget;

  const RoundedTabbarWidget({
    super.key,
    required this.pages,
    required this.tabIcons,
    required this.onTap,
    this.tabBarBackgroundColor = Colors.black87,
    this.itemSelectedColor = Colors.yellow,
    this.itemNormalColor = Colors.yellow,
    this.pinning,
    this.floating = false,
    this.snapping = false,
    this.appbars,
    required this.heightappbar,
    this.scrolls,
    this.scrollPhysics,
    this.notHome,
    this.active,
    this.progress,
    this.bottomWidget,
  });

  @override
  _RoundedTabbarWidgetState createState() => _RoundedTabbarWidgetState();
}

class _RoundedTabbarWidgetState extends State<RoundedTabbarWidget>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late TabController _tabController;
  late List<Widget> _pages;
  late List<Widget> _tabIcons;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _pages = widget.pages ?? [];
    _tabIcons = widget.tabIcons ?? [];
    _tabController = TabController(length: _tabIcons.length, vsync: this);

    // Sync TabController changes to Bloc
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        context.read<HomeBlocBloc>().add(ChangeTabIndex(_tabController.index));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      body: NestedScrollView(
        physics: widget.scrollPhysics,
        controller: widget.scrolls,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: widget.appbars ?? Container(),
            ),
            SliverPadding(
              padding: EdgeInsets.only(bottom: Dimensions.PADDING_SIZE_DEFAULT),
            ),
            SliverToBoxAdapter(
              child: widget.active ?? Container(),
            ),
            SliverOverlapAbsorber(
              handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
              sliver: SliverSafeArea(
                top: false,
                sliver: SliverAppBar(
                  toolbarHeight: 80,
                  floating: widget.floating ?? false,
                  pinned: widget.pinning ?? false,
                  snap: widget.snapping ?? false,
                  surfaceTintColor: Theme.of(context).cardColor,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  elevation: 0,
                  bottom: PreferredSize(
                    preferredSize: Size.fromHeight(
                        widget.notHome == true ? 0 : widget.heightappbar),
                    child: Column(
                      children: [
                        BlocBuilder<HomeBlocBloc, HomeBlocState>(
                          builder: (context, state) {
                            // Update TabController if bloc tabIndex changes externally
                            if (_tabController.index != state.tabIndex) {
                              _tabController.animateTo(state.tabIndex);
                            }

                            return TabBar(
                              padding: EdgeInsets.symmetric(
                                  horizontal: widget.progress == true
                                      ? Dimensions.PADDING_SIZE_DEFAULT
                                      : Dimensions.PADDING_SIZE_SMALL),
                              indicatorSize: TabBarIndicatorSize.tab,
                              controller: _tabController,
                              indicatorColor:
                                  Theme.of(context).secondaryHeaderColor,
                              indicator: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                border: widget.progress == true
                                    ? Border(
                                        bottom: BorderSide(
                                            width: 2,
                                            color: Theme.of(context)
                                                .secondaryHeaderColor),
                                      )
                                    : Border.all(
                                        width: 2,
                                        color: Theme.of(context)
                                            .secondaryHeaderColor,
                                      ),
                                borderRadius: widget.progress == true
                                    ? BorderRadius.zero
                                    : BorderRadius.circular(
                                        Dimensions.RADIUS_LARGE),
                                boxShadow: widget.progress == true
                                    ? []
                                    : [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.5),
                                          spreadRadius: 3,
                                          blurRadius: 5,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                              ),
                              dividerColor: Colors.transparent,
                              indicatorPadding: EdgeInsets.zero,
                              labelPadding: widget.progress == true
                                  ? EdgeInsets.zero
                                  : const EdgeInsets.symmetric(
                                      horizontal: 0, vertical: 3),
                              onTap: widget.onTap,
                              tabs: _tabIcons,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: BlocBuilder<HomeBlocBloc, HomeBlocState>(
          builder: (context, state) {
            return TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
              children: _pages,
            );
          },
        ),
      ),
    );
  }
}
