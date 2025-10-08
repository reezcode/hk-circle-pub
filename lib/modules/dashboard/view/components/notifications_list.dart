import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/modules/dashboard/domain/models/notification_model.dart';
import 'package:hk_circle/modules/dashboard/view/components/notification_item.dart';

class NotificationsList extends StatelessWidget {
  final List<NotificationModel> notifications;
  final Function(NotificationModel)? onNotificationTap;

  const NotificationsList({
    super.key,
    required this.notifications,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) {
      return _buildEmptyState(context);
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Padding(
          padding: EdgeInsets.only(
              bottom: context.rsH(
                  mobile: index == notifications.length - 1 ? 70 : 0)),
          child: NotificationItem(
            notification: notification,
            onTap: () => onNotificationTap?.call(notification),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: context.rsF(mobile: 64),
            color: Colors.grey[400],
          ),
          SizedBox(height: context.rsH(mobile: 16)),
          Text(
            'Tidak ada notifikasi',
            style: TextStyle(
              fontSize: context.rsF(mobile: 16),
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
