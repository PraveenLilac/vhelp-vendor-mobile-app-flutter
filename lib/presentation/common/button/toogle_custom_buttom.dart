import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';

class CustomToggleButton extends StatefulWidget {
  final bool initialValue;
  final VoidCallback onTapOn;
  final VoidCallback onTapOff;

  const CustomToggleButton({
    Key? key,
    this.initialValue = false,
    required this.onTapOn,
    required this.onTapOff,
  }) : super(key: key);

  @override
  State<CustomToggleButton> createState() => _CustomToggleButtonState();
}

class _CustomToggleButtonState extends State<CustomToggleButton> {
  late bool isOn;

  @override
  void initState() {
    super.initState();
    isOn = widget.initialValue;
  }

  void toggleSwitch() {
    setState(() {
      isOn = !isOn;
    });

    if (isOn) {
      widget.onTapOn();
    } else {
      widget.onTapOff();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleSwitch,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 50,
        height: 30,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isOn ? AppColors.lightGreen : Colors.grey.shade300,
        ),
        child: Align(
          alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
