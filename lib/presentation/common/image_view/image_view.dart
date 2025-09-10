import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

class FullScreenImagePage extends StatelessWidget {
  final int initialIndex;
  final List<String>? imagePaths;
  final String? singleImagePath;

  FullScreenImagePage({
    this.initialIndex = 0,
    this.imagePaths,
    this.singleImagePath,
  }) : assert(
          imagePaths != null || singleImagePath != null,
          'Either imagePaths or singleImagePath must be provided',
        );

  @override
  Widget build(BuildContext context) {
    if (singleImagePath != null) {
      return Scaffold(
        appBar: CustomAppBar(
          background: Colors.transparent,
          leading: SvgPicture.asset(
            Images.left,
            color: Theme.of(context).cardColor,
          ),
          title: "",
        ),
        backgroundColor: Colors.black,
        body: SafeArea(
          child: InteractiveViewer(
            maxScale: 4,
            child: Center(
              child: Image.network(
                singleImagePath!,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: CustomAppBar(
          background: Colors.transparent,
          leading: SvgPicture.asset(
            Images.left,
            color: Theme.of(context).cardColor,
          ),
          title: "",
        ),
        backgroundColor: Colors.black,
        body: SafeArea(
          child: PageView.builder(
            controller: PageController(initialPage: initialIndex),
            itemCount: imagePaths!.length,
            itemBuilder: (context, index) {
              return InteractiveViewer(
                maxScale: 4,
                child: Center(
                  child: Image.network(
                    imagePaths![index],
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error, color: Colors.white),
                  ),
                ),
              );
            },
          ),
        ),
      );
    }
  }
}
