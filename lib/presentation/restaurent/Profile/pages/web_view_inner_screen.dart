import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/spinkit_indicator.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({
    super.key,
    required this.url,
    required this.title,
  });

  final String url;
  final String title;

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  WebViewController controller = WebViewController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) => NavigationDecision.navigate,
          onPageFinished: (url) async {
            // await hideHeaderFooter();
            setState(() {
              isLoading = false;
            });
          },
        ),
      )
      ..loadRequest(
        Uri.parse(widget.url),
      );
  }

  // Future<void> hideHeaderFooter() async {
  //
  //   await controller.runJavaScript(hideHeaderScript);
  // }

  @override
  Widget build(BuildContext context) {
    // print("UTS:${widget.url}");
    return Scaffold(
      appBar: CustomAppBar(
        background: Colors.white,
        leading: SvgPicture.asset(Images.left),
        title: widget.title,
      ),
      body: isLoading
          ? const Center(
              child: SpinKitIndicator(
              type: SpinKitType.circle,
            ))
          : WebViewWidget(controller: controller),
    );
  }
}
