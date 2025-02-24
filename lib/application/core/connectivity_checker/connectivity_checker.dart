import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

mixin ConnectivityMixin<T extends StatefulWidget> on State<T> {
  final bool isInternetAlertOn = false;
  late StreamSubscription connectivityStream;

  @override
  void initState() {
    super.initState();
    connectivityStream = Connectivity().onConnectivityChanged.listen((state) {
      // Logger.logSuccess('State is $state');
    });
  }

  @override
  void dispose() {
    connectivityStream.cancel();
    super.dispose();
  }
}
