import 'package:flutter/cupertino.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/completed_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/preparing_card.dart';

class CompletedWidget extends StatelessWidget {
  final ScrollController scrollController;
  final ScrollPhysics scrollPhysics;

  const CompletedWidget({
    super.key,
    required this.scrollController,
    required this.scrollPhysics,
  });

  final List<Map<String, String>> dummyBookings = const [
    {
      'name': 'Jobin',
      'orderNumber': '#254683',
      'time': '10:00 AM',
      'address': 'Arab House, Flat #165, Umm Suqeim, Dubai',
      'items': 'Classic Burger x4\nFried Chicken x1',
      'price': '480\n250',
      'instructions':
          'Lorem ipsum simply dummy text of the printing and typesetting industry.',
      'status': 'Preparing (00:00)',
      'contact': 'Thomas Doe\nDL123585',
    },
    {
      'name': 'Alice',
      'orderNumber': '#254684',
      'time': '10:30 AM',
      'address': 'Marina Walk, Building 2, Dubai Marina',
      'items': 'Pizza Margherita x2\nCoca Cola x2',
      'price': '350\n60',
      'instructions': 'Please ring the doorbell twice.',
      'status': 'Preparing (05:30)',
      'contact': 'Alice Smith\nDL789456',
    },
    {
      'name': 'Mohammed',
      'orderNumber': '#254685',
      'time': '11:00 AM',
      'address': 'Business Bay, Floor 15, Office 1502',
      'items': 'Shawarma Plate x1\nFrench Fries x1',
      'price': '280\n120',
      'instructions': 'Office delivery - call when arrived.',
      'status': 'Preparing (10:15)',
      'contact': 'Mohammed Al Rashid\nDL456789',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      physics: scrollPhysics,
      itemCount: dummyBookings.length,
      itemBuilder: (context, index) {
        return CompletedCard(
          booking: Map<String, String>.from(dummyBookings[index]),
        );
      },
    );
  }
}
