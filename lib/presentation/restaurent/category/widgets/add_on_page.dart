import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/category/models/category_inner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';

class CategorizedAddOnPage extends StatefulWidget {
  final String itemName;

  const CategorizedAddOnPage({
    Key? key,
    this.itemName = 'New Item',
  }) : super(key: key);

  @override
  _CategorizedAddOnPageState createState() => _CategorizedAddOnPageState();
}

class _CategorizedAddOnPageState extends State<CategorizedAddOnPage> {
  final TextEditingController searchController = TextEditingController();
  bool showSearchBar = false;
  List<ProductResponseModel> filteredAddOns = [];
  final Set<int> _selectedAddonIds = {};

  @override
  void initState() {
    super.initState();
    // listener removed; we call _filterAddOns from onChanged with current list
  }

  void _filterAddOns(List<ProductResponseModel> allAddOns) {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredAddOns = allAddOns
          .where((addon) => (addon.name ?? '').toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _toggleAddon(int id) {
    setState(() {
      if (_selectedAddonIds.contains(id)) {
        _selectedAddonIds.remove(id);
      } else {
        _selectedAddonIds.add(id);
      }
    });
  }

  void _submitAddOns(Map<int, String> idToName) {
    if (_selectedAddonIds.isEmpty) {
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

    // Save IDs to bloc state and return names for chip display
    context.read<CategoryBloc>().add(
          CategoryEvent.setSelectedAddonIds(ids: _selectedAddonIds.toList()),
        );
    Navigator.pop(
      context,
      _selectedAddonIds
          .map((id) => idToName[id] ?? '')
          .where((n) => n.isNotEmpty)
          .toList(),
    );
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
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          final List<ProductResponseModel> allAddOns = state.addons;
          final Map<int, String> idToName = {
            for (final a in allAddOns)
              if (a.id != null && (a.name ?? '').isNotEmpty) a.id!: a.name!
          };

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (showSearchBar) _buildSearchSectionUI(allAddOns),
                        if (_selectedAddonIds.isNotEmpty && !showSearchBar)
                          _buildSelectedAddOnsUI(idToName),
                        if (!showSearchBar) _buildAddButton(),
                      ],
                    ),
                  ),
                ),
              ),
              _buildBottomSectionUI(idToName),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchSectionUI(List<ProductResponseModel> allAddOns) {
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
            onChanged: (_) => _filterAddOns(allAddOns),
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
                itemCount: filteredAddOns.length,
                itemBuilder: (context, index) {
                  final addon = filteredAddOns[index];
                  final isSelected =
                      addon.id != null && _selectedAddonIds.contains(addon.id);

                  return ListTile(
                    dense: true,
                    title: Text(
                      addon.name ?? '-',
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
                    onTap:
                        addon.id == null ? null : () => _toggleAddon(addon.id!),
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

  Widget _buildSelectedAddOnsUI(Map<int, String> idToName) {
    return Column(
      children: [
        ..._selectedAddonIds
            .map((id) => _buildSelectedAddonCard(id, idToName[id] ?? '-'))
            .toList(),
        SizedBox(height: 20),
      ],
    );
  }

  Widget _buildSelectedAddonCard(int id, String name) {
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
                  name,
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
            onTap: () => _toggleAddon(id),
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
          setState(() {
            showSearchBar = true;
          });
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

  Widget _buildBottomSectionUI(Map<int, String> idToName) {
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
            onPressed: () => _submitAddOns(idToName),
            width: double.infinity,
            radius: 16,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
