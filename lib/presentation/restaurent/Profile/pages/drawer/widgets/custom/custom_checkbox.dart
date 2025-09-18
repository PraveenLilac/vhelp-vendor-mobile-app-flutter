import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';


class CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;
  final bool isDisabled;

  CustomCheckbox({
    required this.value,
    this.onChanged,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isDisabled ? null : () => onChanged?.call(!value),
      child: Container(

        decoration: BoxDecoration(
          color:isDisabled ?  Theme.of(context).secondaryHeaderColor.withOpacity(0.3): value? Theme.of(context).secondaryHeaderColor:Colors.white,
          border: Border.all(
            color: Colors.grey,
            width: 0.5,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        width: 20,
        height: 20,
        padding: EdgeInsets.all(4),
        child: value
            ? Center(
          child: SvgPicture.asset(
            Images.tick,
            width: 16,
            height: 16,
          ),
        )
            : null,
      ),
    );
  }
}
