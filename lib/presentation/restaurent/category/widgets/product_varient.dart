import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/toogle_custom_buttom.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/category/widgets/add_on_page.dart';

class ProductVariantUi {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  bool isBestSeller = false;
  bool isRecommended = false;
  XFile? image;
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
  final ValueChanged<XFile?>? onImageChanged;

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
    this.onImageChanged,
  });

  @override
  State<ProductMainForm> createState() => _ProductMainFormState();
}

class _ProductMainFormState extends State<ProductMainForm> {
  List<String> _selectedItems = [];
  List<int> _selectedAddonIds = [];
  XFile? _productImage;

  Future<void> _pickProductImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _productImage = picked;
      });
      if (widget.onImageChanged != null) {
        widget.onImageChanged!(picked);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryBloc, CategoryState>(
      builder: (context, state) {
        // Extract addon names and map to ids from the state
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
              ImageUploadSection(onPick: _pickProductImage),
              if (_productImage != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(_productImage!.path),
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _productImage!.name,
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
              ],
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
                  CustomButtonColor(
                    transparent: true,
                    buttonText: 'Choose Add-Ons',
                    height: 50,
                    margin: const EdgeInsets.only(
                        right: 0, left: 0, bottom: 10, top: 2),
                    onPressed: () async {
                      final List<String>? picked =
                          await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CategorizedAddOnPage(),
                        ),
                      );
                      if (picked != null) {
                        setState(() {
                          _selectedItems = picked;
                          _selectedAddonIds = picked
                              .map((name) => addonNameToId[name])
                              .whereType<int>()
                              .toList();
                        });
                        if (widget.onAddonIdsChanged != null) {
                          widget.onAddonIdsChanged!(_selectedAddonIds);
                        }
                        context.read<CategoryBloc>().add(
                              CategoryEvent.setSelectedAddonIds(
                                ids: _selectedAddonIds,
                              ),
                            );
                      }
                    },
                    width: double.infinity,
                    radius: 12,
                    fontSize: 14,
                    buttonColor: AppColors.red,
                  ),
                  if (_selectedItems.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _selectedItems.map((item) {
                        return Chip(
                          label: Text(item),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () {
                            setState(() {
                              _selectedItems.remove(item);
                              _selectedAddonIds = _selectedItems
                                  .map((name) => addonNameToId[name])
                                  .whereType<int>()
                                  .toList();
                            });
                            if (widget.onAddonIdsChanged != null) {
                              widget.onAddonIdsChanged!(_selectedAddonIds);
                            }
                            context.read<CategoryBloc>().add(
                                  CategoryEvent.setSelectedAddonIds(
                                    ids: _selectedAddonIds,
                                  ),
                                );
                          },
                          backgroundColor: Colors.blue.shade100,
                        );
                      }).toList(),
                    ),
                  ],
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
  final VoidCallback? onPick;
  const ImageUploadSection({super.key, this.onPick});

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
                onPressed: onPick,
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

class VariantCard extends StatefulWidget {
  final ProductVariantUi variant;
  final VoidCallback onDelete;

  const VariantCard({super.key, required this.variant, required this.onDelete});

  @override
  State<VariantCard> createState() => _VariantCardState();
}

class _VariantCardState extends State<VariantCard> {
  XFile? _image;

  @override
  void initState() {
    super.initState();
    _image = widget.variant.image;
  }

  Future<void> _pickVariantImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _image = picked;
        widget.variant.image = picked;
      });
    }
  }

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
                onPressed: widget.onDelete),
          ]),
          const SizedBox(height: 16),
          ImageUploadSection(onPick: _pickVariantImage),
          if (_image != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(_image!.path),
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _image!.name,
              style: TextStyle(color: Colors.grey[700], fontSize: 12),
            ),
          ],
          const SizedBox(height: 20),
          _buildTextField('Variant Name', widget.variant.nameController),
          const SizedBox(height: 16),
          _buildTextField('Price', widget.variant.priceController,
              isPrice: true),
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
        onPressed: onPressed,
        width: double.infinity,
        radius: 16,
        fontSize: 16,
      ),
    );
  }
}
