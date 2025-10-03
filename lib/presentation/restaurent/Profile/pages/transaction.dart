import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:redacted/redacted.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/calender.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/transaction_inner.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/widgets/year_picker.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  DateTime selectedDate = DateTime.now();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // Fetch transaction report on open (last 2 years to today handled in bloc)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<ProfileBloc>()
          .add(const ProfileEvent.fetchVendorTransactionReport());
    });
  }

  void updateTransactionReport(DateTime date) {
    setState(() {
      selectedDate = date;
    });
    context
        .read<ProfileBloc>()
        .add(const ProfileEvent.fetchVendorTransactionReport());
  }

  DateTime getStartDateOfWeek(int year, int week) {
    final jan1 = DateTime(year, 1, 1);
    final daysToAdd = (week - 1) * 7 - jan1.weekday + 1;
    return jan1.add(Duration(days: daysToAdd));
  }

  DateTime getEndDateOfWeek(int year, int week) {
    return getStartDateOfWeek(year, week).add(Duration(days: 6));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Transactions",
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(builder: (context, state) {
        final transactions = state.transactions;
        final loading = state.loading;
        return SingleChildScrollView(
          padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  showCustomBottomSheet(context);
                },
                child: CalendarShow(
                  onYearSelected: selectedDate.toLocal().year.toString(),
                ),
              ),
              SizedBox(
                height: Dimensions.PADDING_SIZE_DEFAULT,
              ),
              if (loading)
                const TransactionScreenShimmer()
              else if (transactions.isEmpty)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 110),
                    Center(child: SvgPicture.asset(Images.noData, height: 200)),
                  ],
                )
              else
                ListView.builder(
                  itemCount: transactions.length,
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final t = transactions[index];
                    final week = t.week ?? 0;
                    final startStr = t.dateFrom ?? '';
                    final endStr = t.dateTo ?? '';
                    DateTime? startDate = startStr.isNotEmpty
                        ? DateTime.tryParse(startStr)
                        : null;
                    DateTime? endDate =
                        endStr.isNotEmpty ? DateTime.tryParse(endStr) : null;

                    return EntryAnimation(
                      screenKey: "transaction",
                      delay: Duration(milliseconds: index * 100),
                      child: CardContainer(
                        margin: EdgeInsets.only(
                            bottom: Dimensions.PADDING_SIZE_SMALL),
                        radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
                        color: AppColors.tealvhelp,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: Dimensions.PADDING_SIZE_DEFAULT,
                              vertical: Dimensions.PADDING_SIZE_OVER_LARGE),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(
                                  Dimensions.RADIUS_LARGE)),
                          margin: EdgeInsets.only(
                            left: Dimensions.PADDING_SIZE_DEFAULT,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Week $week",
                                      style: poppinsBold.copyWith(
                                          color: Theme.of(context).shadowColor,
                                          fontSize: Dimensions.fontSizeLarge)),
                                  SizedBox(
                                      height: Dimensions.PADDING_SIZE_SMALL),
                                  Text(
                                      "${startDate != null ? DateFormat('MMM dd').format(startDate) : ''} - ${endDate != null ? DateFormat('MMM dd').format(endDate) : ''}",
                                      style: poppinsRegular.copyWith(
                                          color: Theme.of(context).shadowColor,
                                          fontSize:
                                              Dimensions.fontSizeDefault)),
                                ],
                              ),
                              Text("${t.vendorTotalAmount ?? '0.00'}",
                                  style: poppinsBold.copyWith(
                                      color: Theme.of(context).shadowColor,
                                      fontSize: Dimensions.fontSizeOverLarge)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      }),
    );
  }

  void showCustomBottomSheet(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return YearPickerWidget2(
          onYearSelected: (selectedYear) {
            final newDate = DateTime(selectedYear, 1, 1);
            updateTransactionReport(newDate);
            Navigator.pop(context);
          },
        );
      },
    );
  }
}

// Mock data model

class TransactionScreenShimmer extends StatelessWidget {
  const TransactionScreenShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          ListView.separated(
              shrinkWrap: true,
              itemBuilder: (context, index) => Container(
                    height: 100,
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Week 43 43 43").redacted(
                              context: context,
                              redact: true,
                              configuration: RedactedConfiguration(
                                redactedColor: const Color(0xffe6e6e6),
                                animationDuration:
                                    const Duration(milliseconds: 800),
                              ),
                            ),
                            const SizedBox(
                              height: 22,
                            ),
                            const Text("Week 43 43 43").redacted(
                              context: context,
                              redact: true,
                              configuration: RedactedConfiguration(
                                redactedColor: const Color(0xffe6e6e6),
                                animationDuration:
                                    const Duration(milliseconds: 800),
                              ),
                            )
                          ],
                        ),
                        const Spacer(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Week 43 43 43").redacted(
                              context: context,
                              redact: true,
                              configuration: RedactedConfiguration(
                                redactedColor: const Color(0xffe6e6e6),
                                animationDuration:
                                    const Duration(milliseconds: 800),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ).redacted(
                    context: context,
                    redact: true,
                    configuration: RedactedConfiguration(
                      redactedColor: const Color(0xffd6d6d6),
                      animationDuration: const Duration(milliseconds: 800),
                    ),
                  ),
              separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
              itemCount: 8)
        ],
      ),
    );
  }
}
