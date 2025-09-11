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
                    onAccept: () {
                      showDialog(
                        context: context,
                        builder: (context) => ConfirmationDialog(
                          initialSelectedIndex: state.reason,
                          optionLabels: [
                            'Is it possible to replace an item in the food order?',
                            'Would you prefer give a refund for your purchase?',
                          ],
                          onCancel: () {
                            Navigator.pop(context);
                          },
                          onContinue: (selectedIndex) {
                            if (state.reason == 0) {
                              print('Replace item selected ${state.reason}');
                              Navigator.pop(context);
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(16)),
                                ),
                                builder: (context) => MarkOutOfStockBottomSheet(
                                  heights:
                                      MediaQuery.of(context).size.height * 0.62,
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
                              ).then((selectedItems) {
                                if (selectedItems != null &&
                                    selectedItems is List<OrderItem>) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => ConfirmationDialog(
                                      optionLabels: [
                                        'Replace the selected item(s)?',
                                        'Refund the selected item(s)?',
                                      ],
                                      onCancel: () {
                                        Navigator.pop(context);
                                      },
                                      onContinue: (selectedIndex) {
                                        Navigator.pop(context);

                                        if (selectedIndex == 0) {
                                          // Replace Item logic
                                          print('Replace item selected');
                                        } else {
                                          // Refund logic
                                          print('Refund selected');
                                        }

                                        // Example: You can access selectedItems here
                                        print(
                                            'Selected Items: ${selectedItems.map((e) => e.name).join(', ')}');
                                      },
                                    ),
                                  );
                                }
                              });
                            } else {
                              Navigator.pop(context);
                              // Refund logic
                              print('Refund selected');
                            }
                          },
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
