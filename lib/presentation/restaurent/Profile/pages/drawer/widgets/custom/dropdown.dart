import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final selectedItem;
  final Widget? hintText;
  final bool? isAddvehicle;
  final ValueChanged<String?> onChanged;
  final String iconPath;
  final TextStyle textStyle;
  final FocusNode focusNode;
  final FocusNode? nextFocusNode;
  final Color focusColor;
  final String? Function(String?)? validator;
  final String? prefixIcon;

  CustomDropdown({
    required this.items,
     this.selectedItem,
    required this.onChanged,
    required this.iconPath,
    required this.textStyle,
    required this.focusNode,
    this.nextFocusNode,
    required this.focusColor,
    this.validator,
    this.prefixIcon,  this.isAddvehicle,  this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      onFocusChange: (hasFocus) {
        // if (hasFocus) {
        //   FocusScope.of(context).requestFocus(focusNode);
        // }
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(focusNode);
        },
        child: Container(
            padding:const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            decoration:isAddvehicle==true?BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(10),
            ): BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                width: 0.5,
                color: focusNode.hasFocus ? focusColor : Theme.of(context).hintColor,
              ),
            ),
            child: Row(
              children: [
                if (prefixIcon != null) SvgPicture.asset(prefixIcon!),
                Expanded(
                  child: DropdownButton<String>(
                    borderRadius: BorderRadius.circular(10),
                    icon: SvgPicture.asset(iconPath),
                    hint: hintText,
                    value: selectedItem,
                    isExpanded: true,
                    underline:const SizedBox(),
                    items: items.map((String item) {
                      return  DropdownMenuItem<String>(
                        value: item,
                        child: Text(item, style: textStyle),
                      );
                    }).toList(),
                    elevation: 2,
                    onChanged: (value) {
                      String? error = validator != null ? validator!(value) : null;
                      if (error == null) {
                        onChanged(value);
                        if (nextFocusNode != null) {
                          // FocusScope.of(context).requestFocus(nextFocusNode);
                        }
                      } else {
                        print(error);
                      }
                    },
                    focusColor: focusColor,
                  ),
                ),
              ],
            ),
        ),
      ),
    );
  }
}
