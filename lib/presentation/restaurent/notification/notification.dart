import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';

class NotificationScreen extends StatefulWidget {
  // final VoidCallback onHomeScreenToggle;
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Dummy static notifications
  final List<Map<String, String>> todayNotifications = [
    {
      "title": "Booking Confirmed",
      "message": "Your booking #123 has been confirmed.",
      "imageUrl": "https://via.placeholder.com/150",
      "formattedCreatedAt": "1 hour ago"
    },
    {
      "title": "New Message",
      "message": "You have a new message from support.",
      "imageUrl": "https://via.placeholder.com/150",
      "formattedCreatedAt": "3 hours ago"
    },
  ];

  final List<Map<String, String>> yesterdayNotifications = [
    {
      "title": "Reminder",
      "message": "Your booking #456 expires tomorrow.",
      "imageUrl": "https://via.placeholder.com/150",
      "formattedCreatedAt": "Yesterday"
    },
  ];

  final List<Map<String, String>> olderNotifications = [
    {
      "title": "Welcome",
      "message": "Welcome to the platform!",
      "imageUrl": "https://via.placeholder.com/150",
      "formattedCreatedAt": "Last week"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final back = false; // Assume no argument passed

    return RefreshIndicator(
      backgroundColor: Colors.white,
      onRefresh: () async {
        // Dummy refresh
        await Future.delayed(const Duration(seconds: 1));
        setState(() {}); // Rebuild UI
      },
      child: Scaffold(
        appBar: CustomAppBar(
          onTap: () {
            if (back) {
              Navigator.of(context).pop();
            }
          },
          leading: SvgPicture.asset(Images.left),
          title: "Notification",
        ),
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: [
              if (todayNotifications.isNotEmpty) ...[
                _buildSectionHeader('Today'),
                ...todayNotifications.map(_buildNotificationItem).toList(),
              ],
              if (yesterdayNotifications.isNotEmpty) ...[
                _buildSectionHeader('Yesterday'),
                ...yesterdayNotifications.map(_buildNotificationItem).toList(),
              ],
              if (olderNotifications.isNotEmpty) ...[
                _buildSectionHeader('Earlier Notifications'),
                ...olderNotifications.map(_buildNotificationItem).toList(),
              ],
              const Gap(100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: poppinsBold.copyWith(
            fontSize: Dimensions.fontSizeLarge,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(Map<String, String> notification) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        vertical: 7,
        horizontal: Dimensions.PADDING_SIZE_DEFAULT,
      ),
      title: Text(
        notification['title'] ?? 'No Title',
        style: poppinsBold.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        notification['message'] ?? 'No Message',
        style: poppinsRegular.copyWith(fontWeight: FontWeight.w400),
      ),
      trailing: Text(
        notification['formattedCreatedAt'] ?? 'No Date',
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      leading: notification['imageUrl'] != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                notification['imageUrl']!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported),
              ),
            )
          : const Icon(Icons.notifications),
    );
  }
}
