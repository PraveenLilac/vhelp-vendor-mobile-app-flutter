import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'localization.dart';
export 'package:flutter_gen/gen_l10n/app_localizations.dart';

List<Locale> supportedLocales = const [
  Locale.fromSubtags(
    languageCode: "ar",
    scriptCode: "AE",
    countryCode: "+971",
  ),
  Locale.fromSubtags(
    languageCode: "en",
    scriptCode: "IN",
    countryCode: "+91",
  ),
];

List<LocalizationsDelegate> localizationDelegates = [
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  AppLocalizations.delegate,
];

String localizeString(String text, BuildContext context) {
  switch (text.toLowerCase()) {
    case 'we help in your all needs':
      return AppLocalizations.of(context)!.we_help;
    case 'home service':
      return AppLocalizations.of(context)!.home_service;
    case 'restaurants':
    case 'restaurant':
      return AppLocalizations.of(context)!.restaurants;
    case 'supermarket':
    case 'super market':
      return AppLocalizations.of(context)!.supermarket;
    case 'events & tickets':
    case 'events and tickets':
      return AppLocalizations.of(context)!.events_and_tickets;
    case 'rent a car':
      return AppLocalizations.of(context)!.rent_a_car;
    case 'health care':
      return AppLocalizations.of(context)!.health_care;

    default:
      return text;
  }
}
