import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';

class CircularTimeLoader extends StatefulWidget {
  final Duration duration;
  final Color color;
  final VoidCallback onEnd;

  const CircularTimeLoader({
    super.key,
    required this.duration,
    required this.color,
    required this.onEnd,
  });

  @override
  State createState() => _CircularTimeLoaderState();
}

class _CircularTimeLoaderState extends State<CircularTimeLoader>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: widget.duration,
      builder: (BuildContext context, double? value, Widget? child) {
        return CircularProgressIndicator(
          value: value,
          backgroundColor: AppColors.bgGrey,
          strokeWidth: 12.w,
          strokeCap: StrokeCap.round,
          valueColor: AlwaysStoppedAnimation<Color>(widget.color),
        );
      },
      onEnd: widget.onEnd,
    );
  }
}