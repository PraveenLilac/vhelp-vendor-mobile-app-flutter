import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/home/models/drawer_model.dart';

// Dummy drawer content list
final List<DrawerContent> drawerContent = [
  DrawerContent(icon: 'assets/icons/employee.svg', text: "Employee"),
  DrawerContent(icon: 'assets/icons/faq.svg', text: "FAQ"),
  DrawerContent(icon: 'assets/icons/terms.svg', text: "Terms & Conditions"),
  DrawerContent(icon: 'assets/icons/privacy.svg', text: "Privacy Policy"),
  DrawerContent(icon: 'assets/icons/about.svg', text: "About Us"),
  DrawerContent(icon: 'assets/icons/history.svg', text: "History"),
  DrawerContent(icon: 'assets/icons/reviews.svg', text: "Reviews"),
];

class DrawerScreen extends StatelessWidget {
  final VendorData vendor;

  DrawerScreen({
    Key? key,
    required this.vendor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Drawer(
      width: width / 1.3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Image.network(
                              vendor.logoUrl,
                              height: 50,
                              width: 50,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.account_circle, size: 50),
                            ),
                          ),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vendor.vendorName,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                vendor.email,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      ListView.builder(
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        physics: BouncingScrollPhysics(),
                        itemCount: drawerContent.length + 1,
                        itemBuilder: (context, index) {
                          if (index == drawerContent.length) {
                            return ListTile(
                              onTap: () {
                                print("Logout tapped");
                                Navigator.pop(context); // For demo purposes
                              },
                              leading: Icon(Icons.logout, color: Colors.red),
                              title: Text(
                                "Logout",
                                style: TextStyle(color: Colors.red),
                              ),
                            );
                          }

                          return ListTile(
                            onTap: () {
                              print("Tapped: ${drawerContent[index].text}");
                              // Example navigation
                              Navigator.pop(context);
                            },
                            leading: SvgPicture.asset(
                              drawerContent[index].icon,
                              height: 24,
                              width: 24,
                              placeholderBuilder: (_) =>
                                  Icon(Icons.circle, size: 24),
                            ),
                            title: Text(drawerContent[index].text),
                            trailing: drawerContent[index].arrow != null
                                ? SvgPicture.asset(drawerContent[index].arrow!)
                                : null,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade200,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.support_agent),
                    SizedBox(width: 8),
                    Text("Support Center"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
