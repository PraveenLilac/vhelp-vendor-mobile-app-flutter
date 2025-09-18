import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:redacted/redacted.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/route/app_route.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/animation/entry_animation.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/color_custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/common/button/custom_button.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/add_staff.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/Profile/pages/drawer/widgets/emp_card.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

// Enhanced dummy model for staff
class DummyStaff {
  final String name;
  final String email;
  final String? imageUrl;
  final String staffCode;
  final String empStatus;
  final String availableStatusText;
  final String? cityName;
  final String? area;
  final DateTime? dob; // 🆕 Date of Birth
  final String mobileNumber; // 🆕 Mobile Number
  final String gender; // 🆕 Gender

  DummyStaff({
    required this.name,
    required this.email,
    this.imageUrl,
    required this.staffCode,
    required this.empStatus,
    required this.availableStatusText,
    this.cityName,
    this.area,
    required this.dob,
    required this.mobileNumber,
    required this.gender,
  });
}

class EmployeeScreen extends StatefulWidget {
  EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final String screenKey = "employee-screen";

  final statusColors = {
    "active": const Color(0xff3F9034), // Green
    "inactive": const Color(0xff6B7A85), // Grey
    "busy": const Color(0xff09669F), // Blue
    "not available": const Color(0xffFF6060), // Red
  };

  Color getColorForStatus(String? status) {
    final normalizedStatus = status?.toLowerCase();
    return statusColors[normalizedStatus] ?? statusColors["inactive"]!;
  }

  List<DummyStaff> staffList = [
    DummyStaff(
      name: "John Smith",
      email: "john.smith@example.com",
      imageUrl: "https://via.placeholder.com/150",
      staffCode: "EMP001",
      empStatus: "active",
      availableStatusText: "Available",
      cityName: "New York",
      area: "Manhattan",
      dob: DateTime.parse("1990-01-15"),
      mobileNumber: "9876543210",
      gender: "Male",
    ),
    DummyStaff(
      name: "Jane Doe",
      email: "jane.doe@example.com",
      imageUrl: "https://via.placeholder.com/150",
      staffCode: "EMP002",
      empStatus: "busy",
      availableStatusText: "On Working",
      cityName: "Los Angeles",
      area: "Hollywood",
      dob: DateTime.parse("1992-06-20"),
      mobileNumber: "9123456780",
      gender: "Female",
    ),
    DummyStaff(
      name: "Michael Johnson",
      email: "michael.johnson@example.com",
      imageUrl: "https://via.placeholder.com/150",
      staffCode: "EMP003",
      empStatus: "not available",
      availableStatusText: "Not Available",
      cityName: "Chicago",
      area: "Downtown",
      dob: DateTime.parse("1988-03-10"),
      mobileNumber: "9988776655",
      gender: "Male",
    ),
    DummyStaff(
      name: "Sarah Wilson",
      email: "sarah.wilson@example.com",
      imageUrl: null,
      staffCode: "EMP004",
      empStatus: "inactive",
      availableStatusText: "Inactive",
      cityName: "Miami",
      area: "South Beach",
      dob: DateTime.parse("1995-11-05"),
      mobileNumber: "9001122334",
      gender: "Female",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(
        leading: SvgPicture.asset(Images.left),
        title: "Employees",
      ),
      body: staffList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(Images.noData, height: 180),
                  SizedBox(height: 20),
                  Text("No Employees Available"),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
              child: ListView.builder(
                itemCount: staffList.length,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  final staff = staffList[index];
                  final color = getColorForStatus(staff.empStatus);

                  return EmpCard(
                    staff: staffList,
                    onRefresh: () {
                      setState(() {});
                    },
                  );
                },
              ),
            ),
      bottomNavigationBar: CustomButtonColor(
        buttonColor: AppColors.lightGreen,
        buttonText: "+ Add Staff",
        transparent: true,
        height: height * 0.063,
        margin: EdgeInsets.symmetric(
          horizontal: Dimensions.PADDING_SIZE_DEFAULT,
          vertical: Dimensions.PADDING_SIZE_DEFAULT,
        ),
        onPressed: () {
          CustomNavigator.navigate(AddStaffScreen());
          print("Add staff tapped");
          // Navigate to add staff screen
        },
        width: width,
        radius: 15,
        fontSize: Dimensions.fontSizeDefault,
      ),
    );
  }
}
