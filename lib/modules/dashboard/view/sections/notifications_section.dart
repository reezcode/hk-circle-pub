import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/modules/dashboard/domain/models/notification_model.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/notification_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/notification_event.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/notification_state.dart';
import 'package:hk_circle/modules/dashboard/view/components/notifications_list.dart';

class NotificationsSection extends StatefulWidget {
  const NotificationsSection({super.key});

  @override
  State<NotificationsSection> createState() => _NotificationsSectionState();
}

class _NotificationsSectionState extends State<NotificationsSection>
    with DiCore, DiMixin {
  late NotificationBloc _notificationBloc;

  @override
  void initState() {
    super.initState();
    _notificationBloc = notificationBloc;
    _notificationBloc.add(const LoadNotifications());
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _handleNotificationTap(NotificationModel model) {
    if (model.isPostInvoice) {
      // Navigate to post invoice detail
      routerService.push(InvoiceDetailRoute(
        projectId: model.id.toString(),
        invType: '',
        docType: 'post',
      ));
    } else {
      // Navigate to park invoice detail with specific invoice type
      final invoiceType = model.invoiceType?.value ?? 'bujk';
      routerService.push(InvoiceDetailRoute(
        projectId: model.id.toString(),
        invType: invoiceType,
        docType: 'park',
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationBloc, NotificationState>(
      bloc: _notificationBloc,
      builder: (context, state) {
        if (state is NotificationLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (state is NotificationError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${state.message}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    _notificationBloc.add(const LoadNotifications());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        } else if (state is NotificationSuccess ||
            state is NotificationRefreshing) {
          final notifications = state is NotificationSuccess
              ? state.notifications
              : (state as NotificationRefreshing).notifications;

          return RefreshIndicator(
            onRefresh: () async {
              _notificationBloc.add(const RefreshNotifications());
            },
            child: NotificationsList(
              notifications: notifications,
              onNotificationTap: _handleNotificationTap,
            ),
          );
        } else {
          return const Center(
            child: Text('No notifications available'),
          );
        }
      },
    );
  }
}
