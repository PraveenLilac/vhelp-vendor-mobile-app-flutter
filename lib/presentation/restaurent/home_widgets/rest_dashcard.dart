import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class DashCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int index; // Add index parameter

  const DashCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.index, // Add this
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return BlocBuilder<HomeBlocBloc, HomeBlocState>(
      buildWhen: (previous, current) => previous.tabIndex != current.tabIndex,
      builder: (context, state) {
        final bool isSelected = state.tabIndex == index;

        return CardContainer(
          padding:
              EdgeInsets.symmetric(vertical: Dimensions.PADDING_SIZE_SMALL),
          boxDecoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: isSelected
                ? Border.all(
                    width: 2, color: AppColors.lightGreen.withOpacity(0.5))
                : null,
            borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
            boxShadow: [
              isSelected
                  ? BoxShadow(
                      color: Colors.grey.withOpacity(0.0),
                      spreadRadius: 3,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    )
                  : BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
            ],
          ),
          child: Container(
            height: width / 6.4,
            width: width / 4.8,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(title,
                      style: poppinsBold.copyWith(
                          color: Theme.of(context).shadowColor, fontSize: 22)),
                  Text(subtitle,
                      style: poppinsMedium.copyWith(
                          color: Theme.of(context).shadowColor,
                          fontSize: Dimensions.fontSizeSmall)),
                ],
              ),
            ),
          ),
          color: Theme.of(context).cardColor,
          radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
        );
      },
    );
  }
}
