import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class RestBottomActive extends StatelessWidget {
  final int index;
  final String dashname;
  final String filledIcon;
  final String unfilledIcon;
  final VoidCallback? onTap;

  const RestBottomActive({
    super.key,
    required this.index,
    required this.dashname,
    required this.filledIcon,
    required this.unfilledIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: MediaQuery.of(context).size.width / 5,
        child: BlocBuilder<HomeBlocBloc, HomeBlocState>(
          builder: (context, state) {
            final currentIndex = state.tabIndex;
            final bool isSelected = currentIndex == index;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                Container(
                  width: 24,
                  height: 24,
                  child: isSelected 
                    ? SvgPicture.asset(
                        filledIcon,
                        color: Colors.white,
                        width: 24,
                        height: 24,
                      )
                    : SvgPicture.asset(
                        unfilledIcon,
                        color: Colors.white70,
                        width: 24,
                        height: 24,
                      ),
                ),
                SizedBox(height: 4),
                // Text Label
                Text(
                  dashname,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}