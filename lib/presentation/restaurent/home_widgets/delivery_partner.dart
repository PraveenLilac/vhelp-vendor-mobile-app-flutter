import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/delivery_partner_model.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';

class AssignDeliveryPartnerPage extends StatefulWidget {
  const AssignDeliveryPartnerPage({Key? key}) : super(key: key);

  @override
  State<AssignDeliveryPartnerPage> createState() =>
      _AssignDeliveryPartnerPageState();
}

class _AssignDeliveryPartnerPageState extends State<AssignDeliveryPartnerPage> {
  final TextEditingController searchController = TextEditingController();

  // Track selected partners
  Set<String> selectedPartners = {};

  // Sample data for delivery partners
  final List<DeliveryPartner> deliveryPartners = [
    DeliveryPartner(
        id: "1", name: "Thomas Doe", status: "Available", avatar: "T"),
    DeliveryPartner(
        id: "2", name: "Thomas Doe", status: "Available", avatar: "T"),
    DeliveryPartner(
        id: "3", name: "Thomas Doe", status: "On Delivery", avatar: "T"),
    DeliveryPartner(
        id: "4", name: "Thomas Doe", status: "On Delivery", avatar: "T"),
    DeliveryPartner(
        id: "5", name: "Thomas Doe", status: "Not Available", avatar: "T"),
  ];

  final List<DeliveryPartner> vehiclePartners = [
    DeliveryPartner(
        id: "6", name: "Thomas Doe", status: "Available", avatar: "T"),
    DeliveryPartner(
        id: "7", name: "Thomas Doe", status: "Available", avatar: "T"),
    DeliveryPartner(
        id: "8", name: "Thomas Doe", status: "On Delivery", avatar: "T"),
    DeliveryPartner(
        id: "9", name: "Thomas Doe", status: "On Delivery", avatar: "T"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Assign Delivery Partner",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Staff",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                filled: true,
                fillColor: Colors.grey[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 8),

                  // Delivery Partners Section
                  _buildPartnersList(deliveryPartners, showTitle: false),

                  // Assign to Vehicle Section
                  Container(
                    width: double.infinity,
                    color: Colors.grey[100],
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Text(
                      "Assign to Vhelp",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  _buildPartnersList(vehiclePartners, showTitle: false),

                  SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: EdgeInsets.all(16),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: selectedPartners.isNotEmpty
                  ? () {
                      Navigator.pop(context);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedPartners.isNotEmpty
                    ? AppColors.lightGreen
                    : Colors.grey[300],
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                selectedPartners.isNotEmpty
                    ? "Assign Delivery Partner (${selectedPartners.length})"
                    : "Assign Delivery Partner",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPartnersList(List<DeliveryPartner> partners,
      {bool showTitle = true}) {
    return Container(
      color: Colors.white,
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: partners.length,
        separatorBuilder: (context, index) =>
            Divider(height: 1, color: Colors.grey[200]),
        itemBuilder: (context, index) {
          final partner = partners[index];
          return _buildPartnerTile(partner);
        },
      ),
    );
  }

  Widget _buildPartnerTile(DeliveryPartner partner) {
    Color statusColor = _getStatusColor(partner.status);
    Color statusBgColor = _getStatusBackgroundColor(partner.status);
    bool isSelected = selectedPartners.contains(partner.id);
    bool isSelectable = partner.status == "Available";

    return InkWell(
      onTap: isSelectable
          ? () {
              setState(() {
                if (isSelected) {
                  selectedPartners.remove(partner.id);
                } else {
                  selectedPartners.add(partner.id);
                }
              });
            }
          : null,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: isSelected
            ? AppColors.lightGreen.withOpacity(0.05)
            : Colors.transparent,
        child: Row(
          children: [
            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.lightGreen,
              child: Text(
                partner.avatar,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),

            SizedBox(width: 12),

            // Name and details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    partner.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    partner.name,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),

            // Status badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                partner.status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: statusColor,
                ),
              ),
            ),

            SizedBox(width: 8),

            // Checkbox (only for available partners) - Right side
            if (isSelectable)
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(4), // Square with rounded corners
                  border: Border.all(
                    color:
                        isSelected ? AppColors.lightGreen : Colors.grey[400]!,
                    width: 2,
                  ),
                  color: isSelected ? AppColors.lightGreen : Colors.transparent,
                ),
                child: isSelected
                    ? Icon(
                        Icons.check,
                        size: 14,
                        color: Colors.white,
                      )
                    : null,
              )
            else
              SizedBox(width: 20), // Space for alignment when no checkbox
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "Available":
        return Colors.green;
      case "On Delivery":
        return Colors.blue;
      case "Not Available":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusBackgroundColor(String status) {
    switch (status) {
      case "Available":
        return Colors.green.withOpacity(0.1);
      case "On Delivery":
        return Colors.blue.withOpacity(0.1);
      case "Not Available":
        return Colors.red.withOpacity(0.1);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
