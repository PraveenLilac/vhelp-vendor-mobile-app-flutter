import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class AppDetails {
  static const env = Environment.test;
  static const bundleId = 'com.bingogiveaway.app';
  static const appName = 'Bingo';
  static final globalNavigatorKey = GlobalKey<NavigatorState>();
  static const tokenKey = 'auth';
  static const userKey = 'user';
  static const selectedCountryKey = 'selectedCountry';
  static const privacyPolicy = 'https://test.bingogiveaway.com/privacy-policy';
  static const tearmsAndContitions = 'https://test.bingogiveaway.com/terms-of-service';
  static const playstoreLink = 'https://play.google.com/store/apps/details?id=com.bingogiveaway.app';
  static const appstoreLink = '';
  static const instaClientId = '1697667474139912';
  static const instaClientSecret = '334c0fed7b95cfb67e8333ad48a20d8e';
  static const redirectUrl = 'https://test.bingo.lilacinfotech.com/';
  static String countryCode = '';
}
