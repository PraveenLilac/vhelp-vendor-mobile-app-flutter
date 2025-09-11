import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';

class CategorizedAddOnPage extends StatefulWidget {
  final String itemName;
  final Map<String, List<String>> categorizedAddOns;

  const CategorizedAddOnPage({
    Key? key,
    this.itemName = 'New Item',
    this.categorizedAddOns = const {
      'Cheese': ['Extra Cheese', 'Mozzarella', 'Parmesan', 'Cheddar'],
      'Meat': ['Pepperoni', 'Bacon', 'Sausage', 'Chicken', 'Ham'],
      'Vegetables': ['Mushrooms', 'Onions', 'Tomatoes', 'Olives'],
    },
  }) : super(key: key);

  @override
  _CategorizedAddOnPageState createState() => _CategorizedAddOnPageState();
}

class _CategorizedAddOnPageState extends State<CategorizedAddOnPage> {
  List<String> selectedAddOns = [];
  TextEditingController searchController = TextEditingController();
  bool showSearchBar = false;
  List<String> filteredAddOns = [];

  @override
  void initState() {
    super.initState();
    searchController.addListener(_filterAddOns);
  }

  void _filterAddOns() {
    final query = searchController.text.toLowerCase();
    final allAddOns =
        widget.categorizedAddOns.values.expand((e) => e).toSet().toList();

    setState(() {
      filteredAddOns = allAddOns
          .where((addon) => addon.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _addCustomOrSelectedAddon(String addon) {
    if (addon.trim().isEmpty) return;

    if (!selectedAddOns.contains(addon.trim())) {
      setState(() {
        selectedAddOns.add(addon.trim());
        searchController.clear();
        showSearchBar = false;
      });
    }
  }

  void _removeAddon(String addon) {
    setState(() {
      selectedAddOns.remove(addon);
    });
  }

  void _submitAddOns() {
    if (selectedAddOns.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please add at least one add-on'),
          backgroundColor: Colors.red[400],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    Navigator.pop(context, selectedAddOns);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.itemName,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (showSearchBar) _buildSearchSection(),
                    if (selectedAddOns.isNotEmpty && !showSearchBar)
                      _buildSelectedAddOns(),
                    if (!showSearchBar) _buildAddButton(),
                  ],
                ),
              ),
            ),
          ),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Add-ons Name',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    showSearchBar = false;
                    searchController.clear();
                  });
                },
                child: Text(
                  'Remove',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red[400],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          TextFormField(
            controller: searchController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Enter add-ons name',
              hintStyle: TextStyle(
                color: Colors.grey[400],
                fontSize: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.teal, width: 2),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              filled: true,
              fillColor: Colors.grey[50],
            ),
          ),
          if (searchController.text.isNotEmpty) ...[
            SizedBox(height: 12),
            Container(
              constraints: BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: filteredAddOns.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0 && searchController.text.trim().isNotEmpty) {
                    // Custom addon option
                    return ListTile(
                      dense: true,
                      leading:
                          Icon(Icons.add_circle_outline, color: Colors.teal),
                      title: Text(
                        'Add custom: "${searchController.text.trim()}"',
                        style: TextStyle(fontSize: 14, color: Colors.teal),
                      ),
                      onTap: () =>
                          _addCustomOrSelectedAddon(searchController.text),
                    );
                  }

                  final addonIndex = index - 1;
                  if (addonIndex < 0 || addonIndex >= filteredAddOns.length) {
                    return SizedBox.shrink();
                  }

                  final addon = filteredAddOns[addonIndex];
                  final isSelected = selectedAddOns.contains(addon);

                  return ListTile(
                    dense: true,
                    title: Text(
                      addon,
                      style: TextStyle(
                        fontSize: 14,
                        color: isSelected ? Colors.grey[500] : Colors.black,
                        decoration:
                            isSelected ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check, color: Colors.teal, size: 20)
                        : null,
                    onTap: isSelected
                        ? null
                        : () => _addCustomOrSelectedAddon(addon),
                  );
                },
              ),
            ),
          ],
          SizedBox(height: 16),
          _buildAddButton(isInSearchMode: true),
        ],
      ),
    );
  }

  Widget _buildSelectedAddOns() {
    return Column(
      children: [
        ...selectedAddOns
            .map((addon) => _buildSelectedAddonCard(addon))
            .toList(),
        SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSelectedAddonCard(String addon) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add-ons Name',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  addon,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _removeAddon(addon),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Remove',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddButton({bool isInSearchMode = false}) {
    return Container(
      width: double.infinity,
      child: CustomButtonColor(
        onPressed: () {
          if (isInSearchMode && searchController.text.isNotEmpty) {
            _addCustomOrSelectedAddon(searchController.text);
          } else {
            setState(() {
              showSearchBar = true;
            });
          }
        },
        margin: EdgeInsets.only(right: 50, left: 50),
        radius: 16,
        fontSize: 16,
        buttonText: '+ Add-ons',
        buttonColor: AppColors.red,
        height: 60,
        transparent: true,
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: SafeArea(
        child: Container(
          width: double.infinity,
          child: CustomButtonColor(
            buttonColor: AppColors.lightGreen,
            transparent: true,
            buttonText: "Submit",
            height: 60,
            margin: const EdgeInsets.all(5),
            onPressed: () {},
            width: double.infinity,
            radius: 16,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
