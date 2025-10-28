import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';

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
  String? productImagePath;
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
              onImageChanged: (xfile) =>
                  setState(() => productImagePath = xfile?.path),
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
    final bloc = context.read<CategoryBloc>();
    final selectedAddonIds = bloc.state.selectedAddonIds;

    // Build request body per API spec
    final Map<String, dynamic> body = {
      'id': null,
      'category_id': bloc.state.selectedCategoryId,
      'sub_category_id': null,
      'name': productNameController.text,
      'description': descriptionController.text,
      'image': productImagePath,
      'is_veg': isVeg,
      'is_deal': isBestSeller,
      'is_recommended': isRecommended,
      'is_special_offer': false,
      'is_most_booked': false,
      'base_shop_price': double.tryParse(priceController.text) ?? 0.0,
      'variants': variants
          .map((v) => {
                'id': null,
                'name': v.nameController.text,
                'shop_price': double.tryParse(v.priceController.text) ?? 0.0,
                'image': v.image?.path,
              })
          .toList(),
      'addons': selectedAddonIds,
    };

    bloc.add(CategoryEvent.storeProduct(body: body));
  }
}
