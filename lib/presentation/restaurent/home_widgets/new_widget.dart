import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/product_varient_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/new_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/accept_popup.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/widgets/issue_popup.dart';

class NewWidget extends StatefulWidget {
  final ScrollController scrollController;
  final ScrollPhysics scrollPhysics;

  const NewWidget({
    super.key,
    required this.scrollController,
    required this.scrollPhysics,
  });

  @override
  State<NewWidget> createState() => _NewWidgetState();
}

class _NewWidgetState extends State<NewWidget> {
  // Dummy data
  final List<Map<String, String>> dummyBookings = List.generate(
    5,
    (index) => {
      'name': 'User $index',
      'orderNumber': 'ORD00$index',
      'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      'time': DateFormat('hh:mm a').format(DateTime.now()),
      'address': '123 Main St, City $index',
      'service': 'Cleaning Service',
      'price': '\$${(index + 1) * 20}',
    },
  );

  List<bool> expandedCards = [];

  @override
  void initState() {
    super.initState();
    expandedCards = List.generate(dummyBookings.length, (index) => false);
  }

  void toggleCard(int index) {
    setState(() {
      expandedCards[index] = !expandedCards[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: widget.scrollController,
      physics: widget.scrollPhysics,
      itemCount: dummyBookings.length,
      itemBuilder: (context, index) {
        final booking = dummyBookings[index];
        final isExpanded = expandedCards[index];

        return BlocBuilder<HomeBlocBloc, HomeBlocState>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () => toggleCard(index),
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: NewCard(
                    booking: booking,
                    isExpanded: isExpanded,
                    onOutOfStock: () {
                      showDialog(
                        context: context,
                        builder: (context) => ConfirmationDialog(
                          initialSelectedIndex: state.reason,
                          optionLabels: [
                            'Is it possible to replace an item in the food order?',
                            'Would you prefer give a refund for your purchase?',
                          ],
                          orderItems: [
                            OrderItem(
                                name: "Classic Burger",
                                quantity: "x4",
                                price: "480"),
                            OrderItem(
                                name: "Fried Chicken",
                                quantity: "x1",
                                price: "250"),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
