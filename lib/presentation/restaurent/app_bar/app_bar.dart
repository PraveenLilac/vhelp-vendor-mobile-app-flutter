import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? leading;
  final String? title;
  final Color? background;
  final List<Widget>? actions;
  final Function()? onTap;
  final bool? hideBack;

  CustomAppBar(
      {this.leading,
      this.title,
      this.actions,
      this.onTap,
      this.background,
      this.hideBack = false});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
      backgroundColor: background ?? Theme.of(context).scaffoldBackgroundColor,
      centerTitle: true,
      leading: hideBack == false
          ? GestureDetector(
              onTap: onTap ?? () => Navigator.pop(context),
              child: Container(padding: EdgeInsets.all(15), child: leading),
            )
          : null,
      title: Text(
        title ?? "",
        style: poppinsBold.copyWith(
            color: Theme.of(context).shadowColor,
            fontSize: Dimensions.fontSizeLarge),
      ),
      actions: actions ?? [],
    );
  }
}
