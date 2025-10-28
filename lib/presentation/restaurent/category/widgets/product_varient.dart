import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/toogle_custom_buttom.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/Widgets/custom_dropdown.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/add_on_page.dart';

class ProductVariantUi {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  bool isBestSeller = false;
  bool isRecommended = false;
}

class ProductMainForm extends StatefulWidget {
  final TextEditingController productNameController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;
  final bool isVeg;
  final bool isNonVeg;
  final bool isRecommended;
  final bool isBestSeller;
  final VoidCallback onVegSelected;
  final VoidCallback onNonVegSelected;
  final ValueChanged<bool> onRecommendedChanged;
  final ValueChanged<bool> onBestSellerChanged;
  final ValueChanged<List<int>>? onAddonIdsChanged;

  const ProductMainForm({
    super.key,
    required this.productNameController,
    required this.descriptionController,
    required this.priceController,
    required this.isVeg,
    required this.isNonVeg,
    required this.isRecommended,
    required this.isBestSeller,
    required this.onVegSelected,
    required this.onNonVegSelected,
    required this.onRecommendedChanged,
    required this.onBestSellerChanged,
    this.onAddonIdsChanged,
  });

  @override
  State<ProductMainForm> createState() => _ProductMainFormState();
}

class _ProductMainFormState extends State<ProductMainForm> {
  List<String> _selectedItems = [];
  List<int> _selectedAddonIds = [];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryBloc, CategoryState>(
      builder: (context, state) {
        // Extract addon names and map to ids from the state
        final List<String> availableAddons = state.addons
            .map((addon) => addon.name ?? '')
            .where((name) => name.isNotEmpty)
            .toList();
        final Map<String, int> addonNameToId = {
          for (final addon in state.addons)
            if ((addon.name ?? '').isNotEmpty && addon.id != null)
              addon.name!: addon.id!
        };

        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(8)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ImageUploadSection(),
              const SizedBox(height: 20),
              _buildTextField('Product Name', widget.productNameController),
              const SizedBox(height: 16),
              _buildTextField('Description', widget.descriptionController,
                  maxLines: 3),
              const SizedBox(height: 20),
              _buildFoodTypeSelector(),
              const SizedBox(height: 20),
              _buildTextField('Price', widget.priceController, isPrice: true),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Add-Ons',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700])),
                  const SizedBox(height: 12),
                  MultiSelectDropdown(
                    items: availableAddons,
                    selectedItems: _selectedItems,
                    onSelectionChanged: (selectedList) {
                      setState(() {
                        _selectedItems = selectedList;
                        _selectedAddonIds = selectedList
                            .map((name) => addonNameToId[name])
                            .whereType<int>()
                            .toList();
                        if (widget.onAddonIdsChanged != null) {
                          widget.onAddonIdsChanged!(_selectedAddonIds);
                        }
                        // also store selected ids in CategoryBloc state
                        context.read<CategoryBloc>().add(
                              CategoryEvent.setSelectedAddonIds(
                                ids: _selectedAddonIds,
                              ),
                            );
                      });
                    },
                    hint: 'Select add-ons',
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildToggleOption('Best Seller', widget.isBestSeller,
                  widget.onBestSellerChanged),
              const SizedBox(height: 12),
              _buildToggleOption('Recommended', widget.isRecommended,
                  widget.onRecommendedChanged),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {int maxLines = 1, bool isPrice = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700])),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: isPrice ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            hintText: isPrice ? 'eg. 400.00' : 'Type here',
            hintStyle: TextStyle(color: Colors.grey[400]),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildFoodTypeSelector() {
    return Row(
      children: [
        _buildFoodTypeChip(
            'Veg', widget.isVeg, Colors.green, widget.onVegSelected),
        SizedBox(width: 12),
        _buildFoodTypeChip(
            'Non-Veg', widget.isNonVeg, Colors.red, widget.onNonVegSelected),
      ],
    );
  }

  Widget _buildFoodTypeChip(
      String label, bool isSelected, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.05) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Colored circle indicator
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
              ),
            ),
            const SizedBox(width: 8),
            // Label text
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black87 : Colors.grey[600],
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleOption(
      String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[700])),
        CustomToggleButton(
          onTapOff: () {},
          onTapOn: () {},
        ),
      ],
    );
  }
}

class ImageUploadSection extends StatelessWidget {
  const ImageUploadSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 24),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        width: double.infinity,
        // 80% of screen width, you can adjust as needed
        constraints: BoxConstraints(maxWidth: 400),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Replace with your preferred SVG or use Icons if no SVG package available
            const Icon(
              Icons.cloud_upload_outlined,
              color: AppColors.lightGreen, // green outline
              size: 48,
            ),
            const SizedBox(height: 16),
            const Text(
              'Add product image',
              style: TextStyle(
                color: Color(0xFF282138), // dark text
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 120,
              child: ElevatedButton(
                onPressed: () {/* upload action */},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  'Upload file',
                  style: TextStyle(
                    color: Color(0xFF282138),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VariantCard extends StatelessWidget {
  final ProductVariantUi variant;
  final VoidCallback onDelete;

  const VariantCard({super.key, required this.variant, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Variant Images',
                style: TextStyle(
                    fontWeight: FontWeight.w500, color: Colors.grey[700])),
            IconButton(
                icon: Icon(Icons.close, color: Colors.grey),
                onPressed: onDelete),
          ]),
          const SizedBox(height: 16),
          const ImageUploadSection(),
          const SizedBox(height: 20),
          _buildTextField('Variant Name', variant.nameController),
          const SizedBox(height: 16),
          _buildTextField('Price', variant.priceController, isPrice: true),
          // const SizedBox(height: 20),
          // _buildToggleOption('Best Seller', variant.isBestSeller,
          //     (v) => variant.isBestSeller = v),
          // const SizedBox(height: 12),
          // _buildToggleOption('Recommended', variant.isRecommended,
          //     (v) => variant.isRecommended = v),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {int maxLines = 1, bool isPrice = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700])),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: isPrice ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            hintText: isPrice ? 'eg. 400.00' : 'Type here',
            hintStyle: TextStyle(color: Colors.grey[400]),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  // Widget _buildToggleOption(
  //     String label, bool value, ValueChanged<bool> onChanged) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Text(label, style: TextStyle(color: Colors.grey[700])),
  //       CustomToggleButton(
  //         onTapOff: () {},
  //         onTapOn: () {},
  //       ),
  //     ],
  //   );
  // }
}

class AddVariantButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AddVariantButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return CustomButtonColor(
      transparent: true,
      buttonText: "+ Add Variant",
      height: 50,
      margin: const EdgeInsets.only(right: 50, left: 50, bottom: 10, top: 2),
      onPressed: onPressed,
      width: double.infinity,
      radius: 16,
      fontSize: 16,
      buttonColor: AppColors.red,
    );
  }
}

class SubmitButton extends StatelessWidget {
  final VoidCallback onPressed;
  const SubmitButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        transparent: true,
        buttonText: "Submit",
        height: 60,
        margin: const EdgeInsets.all(5),
        onPressed: () {
          CustomNavigator.navigate(CategorizedAddOnPage());
        },
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }
}
