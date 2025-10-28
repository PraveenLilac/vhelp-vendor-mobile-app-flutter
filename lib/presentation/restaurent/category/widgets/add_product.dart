import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/category/product_varient_model.dart';

import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/product_varient.dart';

class ProductFormPage extends StatefulWidget {
  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  List<ProductVariantUi> variants = [];
  bool isVeg = true;
  bool isNonVeg = false;
  bool isRecommended = false;
  bool isBestSeller = false;
 @override
  void initState() {
    super.initState();
    // Fetch products for provided category/flags
    context.read<CategoryBloc>().add(
      const CategoryEvent.getAddons(
        categoryId: null,
        isRecommended: false,
        isSpecialOffer: false,
        isMostBooked: false,
        isAddon: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: CustomAppBar(
        leading: BackButton(color: Colors.black),
        title: 'New Item',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ProductMainForm(
              productNameController: productNameController,
              descriptionController: descriptionController,
              priceController: priceController,
              isVeg: isVeg,
              isNonVeg: isNonVeg,
              isRecommended: isRecommended,
              isBestSeller: isBestSeller,
              onVegSelected: () => setState(() {
                isVeg = true;
                isNonVeg = false;
              }),
              onNonVegSelected: () => setState(() {
                isVeg = false;
                isNonVeg = true;
              }),
              onRecommendedChanged: (v) => setState(() => isRecommended = v),
              onBestSellerChanged: (v) => setState(() => isBestSeller = v),
            ),
            SizedBox(height: 16),
            ...variants.map((variant) => VariantCard(
                  variant: variant,
                  onDelete: () => setState(() {
                    variants.remove(variant);
                  }),
                )),
            SizedBox(height: 16),
            AddVariantButton(
              onPressed: () => setState(() => variants.add(ProductVariantUi())),
            ),
            SizedBox(height: 16),
            SubmitButton(
              onPressed: _submitProduct,
            ),
          ],
        ),
      ),
    );
  }

  void _submitProduct() {
    final productData = {
      'productName': productNameController.text,
      'description': descriptionController.text,
      'price': priceController.text,
      'isVeg': isVeg,
      'isBestSeller': isBestSeller,
      'isRecommended': isRecommended,
      'variants': variants
          .map((v) => {
                'name': v.nameController.text,
                'price': v.priceController.text,
                'isBestSeller': v.isBestSeller,
                'isRecommended': v.isRecommended,
              })
          .toList(),
    };

    print('Product Data: $productData');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text('Product submitted successfully!'),
          backgroundColor: Colors.teal),
    );
  }
}
