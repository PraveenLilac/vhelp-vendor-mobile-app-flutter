import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/app_bar/app_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/profile/profile_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/models/notification_models.dart';

class NotificationScreen extends StatefulWidget {
  // final VoidCallback onHomeScreenToggle;
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const ProfileEvent.fetchNotifications());
  }

  @override
  Widget build(BuildContext context) {
    final back = false; // Assume no argument passed

    return RefreshIndicator(
      backgroundColor: Colors.white,
      onRefresh: () async {
        context
            .read<ProfileBloc>()
            .add(const ProfileEvent.fetchNotifications());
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
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state.notificationsLoading) {
              return const Center(child: CupertinoActivityIndicator());
            }
            if (state.notificationsGrouped.isEmpty) {
              return const Center(child: Text('No notifications'));
            }

            final sections = state.notificationsGrouped.entries.toList();
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  for (final entry in sections) ...[
                    _buildSectionHeader(entry.key),
                    ...entry.value
                        .whereType<AppNotification>()
                        .map((n) => _buildNotificationItem(n))
                        .toList(),
                  ],
                  const Gap(100),
                ],
              ),
            );
          },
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

  Widget _buildNotificationItem(AppNotification notification) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(
        vertical: 7,
        horizontal: Dimensions.PADDING_SIZE_DEFAULT,
      ),
      title: Text(
        notification.title,
        style: poppinsBold.copyWith(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        notification.message,
        style: poppinsRegular.copyWith(fontWeight: FontWeight.w400),
      ),
      trailing: Text(
        notification.formattedCreatedAt,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      leading: notification.imageUrl != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                notification.imageUrl!,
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
