// screens/maid_history_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/rest_history/rest_history_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/cancelled_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/completed_widget.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

class RestHistoryScreen extends StatefulWidget {
  const RestHistoryScreen({super.key});

  @override
  State<RestHistoryScreen> createState() => _RestHistoryScreenState();
}

class _RestHistoryScreenState extends State<RestHistoryScreen>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        context
            .read<RestHistoryBloc>()
            .add(ChangeMaidTabIndex(index: _tabController.index));
      }
    });

    // Load initial data
    context.read<RestHistoryBloc>().add(LoadMaidHistoryData());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Icon(Icons.arrow_back_ios,
                color: Theme.of(context).primaryColor),
          ),
        ),
        title: 'History',
        hideBack: true,
      ),
      body: BlocBuilder<RestHistoryBloc, RestHistoryState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.errorMessage}',
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<RestHistoryBloc>().add(
                            const RestHistoryEvent.loadMaidHistoryData(),
                          );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                // Search Field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      final currentTab =
                          state.tabIndex == 0 ? 'completed' : 'cancelled';
                      context.read<RestHistoryBloc>().add(
                            RestHistoryEvent.searchMaidOrders(
                              query: value,
                            ),
                          );
                    },
                    decoration: InputDecoration(
                      hintText: 'Search order ID or name',
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search,
                          color: Theme.of(context).hintColor),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Tab Bar
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(),
                    indicatorColor: Colors.transparent,
                    dividerColor: Colors.transparent,
                    indicatorPadding: EdgeInsets.zero,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                    tabs: [
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        child: _buildHistoryCard(
                          'Completed (${state.filteredCompletedOrders.length})',
                          state.tabIndex == 0,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 4),
                        child: _buildHistoryCard(
                          'Cancelled (${state.filteredCancelledOrders.length})',
                          state.tabIndex == 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Tab Content
                IndexedStack(
                  index: state.tabIndex,
                  children: [
                    MaidCompletedWidget(
                        orderData: state.filteredCompletedOrders),
                    MaidCancelledWidget(
                        orderData: state.filteredCancelledOrders),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHistoryCard(String title, bool isSelected) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: width / 8,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          width: 1.2,
          color: isSelected ? AppColors.tealvhelp : Colors.transparent,
        ),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? AppColors.tealvhelp
                : Theme.of(context).shadowColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
