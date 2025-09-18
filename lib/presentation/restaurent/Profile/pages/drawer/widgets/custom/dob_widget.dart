import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/custom/calender_bottom_sheet.dart';

class DobWidget extends StatefulWidget {
  const DobWidget({
    super.key,
    this.isDob = true,
    this.enableHeaderTap = true,
    this.borderColor,
    this.fillColor,
    this.headerText,
    this.date,
    this.unfocus,
  });

  final bool isDob;
  final bool enableHeaderTap;
  final Color? borderColor;
  final Color? fillColor;
  final String? headerText;
  final DateTime? date;
  final VoidCallback? unfocus;

  @override
  State<DobWidget> createState() => _DobWidgetState();
}

class _DobWidgetState extends State<DobWidget> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.date;
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  void _openDatePicker() async {
    if (widget.unfocus != null) {
      widget.unfocus!();
    }

    final DateTime? pickedDate = await DatePicker().openDatePicker(
      context,
      allowPreviousDates: widget.isDob,
      isPreviousOnly: widget.isDob,
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _openDatePicker,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: Dimensions.PADDING_SIZE_DEFAULT,
              horizontal: Dimensions.PADDING_SIZE_DEFAULT,
            ),
            decoration: BoxDecoration(
              color: widget.fillColor ?? Colors.transparent,
              borderRadius: BorderRadius.circular(Dimensions.RADIUS_DEFAULT),
              border: Border.all(
                width: 0.5,
                color: _selectedDate != null
                    ? (widget.borderColor ?? Theme.of(context).hintColor)
                    : Theme.of(context).dividerColor,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SvgPicture.asset("assets/icons/calendar.svg"),
                    SizedBox(width: Dimensions.PADDING_SIZE_DEFAULT),
                    Text(
                      _selectedDate == null
                          ? "DD/MM/YYYY"
                          : DateFormat('yyyy-MM-dd').format(_selectedDate!),
                      style: poppinsRegular.copyWith(
                        fontSize: Dimensions.fontSizeDefault,
                      ),
                    ),
                  ],
                ),
                SvgPicture.asset("assets/icons/arrow.svg"),
              ],
            ),
          ),
          if (_selectedDate == null)
            Padding(
              padding: const EdgeInsets.only(top: 4, left: 14),
              child: Text(
                "Select date of birth",
                style: TextStyle(
                  fontSize: Dimensions.fontSizeDefault,
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
