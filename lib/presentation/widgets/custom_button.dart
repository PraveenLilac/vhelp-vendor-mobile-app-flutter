import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPress,
    required this.color,
    required this.widget,
    this.padding,
  });

  final VoidCallback onPress;
  final Color color;
  final Widget widget;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(
          padding ?? EdgeInsets.zero,
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        backgroundColor: WidgetStatePropertyAll(color),
      ),
      onPressed: onPress,
      child: widget,
    );
  }
}
