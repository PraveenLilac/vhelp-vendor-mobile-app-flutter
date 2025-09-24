import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/timeline.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';

class MaidApiTimelinePage extends StatefulWidget {
  const MaidApiTimelinePage({super.key, this.events});
  final List<TimelineEvent>? events;

  @override
  State<MaidApiTimelinePage> createState() => _MaidApiTimelinePageState();
}

class _MaidApiTimelinePageState extends State<MaidApiTimelinePage> {
  @override
  Widget build(BuildContext context) {
    return CardContainer(
      color: Theme.of(context).cardColor,
      radius: BorderRadius.circular(Dimensions.RADIUS_LARGE),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
                top: Dimensions.PADDING_SIZE_DEFAULT,
                left: Dimensions.PADDING_SIZE_DEFAULT),
            child: Text("Timeline",
                style: poppinsBold.copyWith(
                    color: AppColors.lightGreen,
                    fontSize: Dimensions.fontSizeLarge)),
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemCount: widget.events?.length,
            itemBuilder: (context, index) {
              final event = widget.events?[index];
              return MaidTimelineTile(
                event: event!,
                isLast: index == widget.events!.length - 1,
              );
            },
          ),
        ],
      ),
    );
  }
}

class MaidTimelineTile extends StatelessWidget {
  final TimelineEvent event;
  final bool isLast;

  MaidTimelineTile({required this.event, required this.isLast});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Container(
            width: width,
            padding: const EdgeInsets.all(12.0),
            child: Text(event.work,
                style: poppinsRegular.copyWith(
                    color: Theme.of(context).shadowColor,
                    fontSize: Dimensions.fontSizeDefault)),
          ),
        ),
        Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: event.isActive
                        ? const Color(0xffF8F8FA).withOpacity(0.5)
                        : const Color(0xffF8F8FA),
                  ),
                  child: ClipOval(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        color: event.isActive
                            ? const Color(0xffF8F8FA).withOpacity(0.2)
                            : Colors.transparent,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                  ),
                  child: Icon(
                    Icons.circle,
                    size: 15,
                    color: event.isActive
                        ? Theme.of(context).secondaryHeaderColor
                        : const Color(0xffF8F8FA),
                  ),
                ),
              ],
            ),
            if (!isLast)
              Container(
                width: 5,
                height: 30,
                color: event.isActive
                    ? const Color(0xffF8F8FA)
                    : const Color(0xffF8F8FA),
              ),
          ],
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                if (event.date != null)
                  Text(event.date ?? "",
                      style: poppinsRegular.copyWith(
                          color: Theme.of(context).shadowColor,
                          fontSize: Dimensions.fontSizeExtraSmall)),
                // Text(event.time,
                //     style: poppinsRegular.copyWith(
                //         color: Theme.of(context).shadowColor,
                //         fontSize: Dimensions.fontSizeExtraSmall)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
