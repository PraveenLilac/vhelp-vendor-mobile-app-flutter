import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:injectable/injectable.dart';

class DeeplinkServeice {
  DeeplinkServeice() {
    init();
  }
  final _appLinks = AppLinks(); // AppLinks is singleton
  StreamController<Uri> appLinkController = StreamController<Uri>.broadcast();
  StreamSubscription<Uri>? _controller;
// Subscribe to all events (initial link and further)

  void init() {
    // Logger.logSuccess('DeeplinkServeice initalized');

    _controller = _appLinks.uriLinkStream.listen(
      (uri) {
        // Logger.logSuccess('Uri Data: ${uri.queryParameters}');
        appLinkController.add(uri);
      },
    );
  }

  @disposeMethod
  void dispose() {
    _controller?.cancel();
    appLinkController.close();
  }
}
