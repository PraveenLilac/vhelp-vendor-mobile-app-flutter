import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/enums.dart';

import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/category_list.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/sizedbox_util.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/toogle_custom_buttom.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/add_product.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/category_inner_page.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/home_widgets/card/card_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RestaurantItemListScreen extends StatefulWidget {
  final String? catName;
  final String? catId;
  final bool isRecommended;
  final bool isSpecialOffer;
  final bool isMostBooked;
  final bool isAddon;

  const RestaurantItemListScreen({
    super.key,
    this.catId,
    this.catName,
    this.isRecommended = false,
    this.isSpecialOffer = false,
    this.isMostBooked = false,
    this.isAddon = false,
  });

  @override
  State<RestaurantItemListScreen> createState() =>
      _RestaurantItemListScreenState();
}

class _RestaurantItemListScreenState extends State<RestaurantItemListScreen> {
  final Map<int, bool> recommendedStatus = {};

  @override
  void initState() {
    super.initState();
    context.read<CategoryBloc>().add(
          CategoryEvent.getProducts(
            categoryId: widget.catId != null
                ? int.tryParse(widget.catId.toString())
                : null,
            isRecommended: widget.isRecommended,
            isSpecialOffer: widget.isSpecialOffer,
            isMostBooked: widget.isMostBooked,
            isAddon: widget.isAddon,
          ),
        );
    context.read<CategoryBloc>().add(
          SelectedCategory(
            id: int.tryParse(widget.catId ?? '') ?? 0,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: SvgPicture.asset(Images.left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            return Text(
              "${widget.catName} (${state.products.length})",
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state.categoryStatusInner == CategoryStatusInner.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.categoryStatusInner == CategoryStatusInner.error) {
            return Center(
                child: Text(state.errorMessage ?? "Error loading products"));
          }
          if (state.products.isEmpty) {
            return const Center(child: Text("No products found"));
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final item = state.products[index];
              recommendedStatus.putIfAbsent(index, () => true);

              return GestureDetector(
                onTap: () {
                  CustomNavigator.navigate(RestaurantDetailPage(
                      itemId: item.id.toString(), itemName: item.name));
                },
                child: CardContainer(
                  color: Theme.of(context).cardColor,
                  radius: BorderRadius.circular(16),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            item.imageUrl ?? "",
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name ?? "",
                                style: poppinsMedium600.copyWith(
                                  fontSize: 16,
                                  color: Theme.of(context).shadowColor,
                                ),
                              ),
                              SizedBox(width: 16),
                              Text(
                                item.isVeg == 1 ? "Veg" : "Non Veg",
                                style: poppinsRegular.copyWith(
                                  fontSize: 14,
                                  color: Theme.of(context).shadowColor,
                                ),
                              ),
                              SizedBox(width: 16),
                              // Text(
                              //   item.type ?? "",
                              //   style: poppinsRegular.copyWith(
                              //     fontSize: 14,
                              //     color: Theme.of(context).shadowColor,
                              //   ),
                              // ),
                              SizedBox(width: 16),
                              Text(
                                item.baseActualPrice ?? "",
                                style: poppinsMedium.copyWith(
                                  fontSize: 14,
                                  color: Theme.of(context).shadowColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            PopupMenuButton<String>(
                              icon: Icon(Icons.more_vert),
                              itemBuilder: (BuildContext context) => [
                                const PopupMenuItem(
                                  value: "edit",
                                  child: Text("Edit"),
                                ),
                                const PopupMenuItem(
                                  value: "hide",
                                  child: Text("Hide"),
                                ),
                                const PopupMenuItem(
                                  value: "delete",
                                  child: Text(
                                    "Delete",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                              onSelected: (value) {
                                if (value == "edit") {
                                  // Navigate to edit page or show edit dialog
                                  // CustomNavigator.navigate(
                                  //     ProductFormPage(product: item));
                                } else if (value == "hide") {
                                  context.read<CategoryBloc>().add(
                                        CategoryEvent.changeStatusProduct(
                                          productHeadId: item.id!,
                                        ),
                                      );
                                } else if (value == "delete") {
                                  // context.read<CategoryBloc>().add(
                                  //       CategoryEvent.deleteProduct(
                                  //         productHeadId: item.id!,
                                  //       ),
                                  //     );
                                }
                              },
                            ),
                            SizedBox(width: 16),
                            CustomToggleButton(
                              initialValue: item.isOutOfStock == 1,
                              onTapOn: () {
                                context.read<CategoryBloc>().add(
                                      CategoryEvent.markOutOfStockProduct(
                                        productHeadId: item.id!,
                                      ),
                                    );
                                print("Switched ON");
                              },
                              onTapOff: () {
                                context.read<CategoryBloc>().add(
                                      CategoryEvent.markOutOfStockProduct(
                                        productHeadId: item.id!,
                                      ),
                                    );
                                print("Switched OFF");
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        transparent: true,
        buttonText: "+ Add New Item",
        height: 60,
        margin: const EdgeInsets.all(16),
        onPressed: () {
          CustomNavigator.navigate(ProductFormPage());
        },
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }
}
