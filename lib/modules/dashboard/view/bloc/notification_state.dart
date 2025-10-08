import '../../domain/models/notification_model.dart';

abstract class NotificationState {
  const NotificationState();
}

class NotificationInitial extends NotificationState {
  const NotificationInitial();
}

class NotificationLoading extends NotificationState {
  const NotificationLoading();
}

class NotificationSuccess extends NotificationState {
  final List<NotificationModel> notifications;

  const NotificationSuccess({required this.notifications});
}

class NotificationError extends NotificationState {
  final String message;

  const NotificationError({required this.message});
}

class NotificationRefreshing extends NotificationState {
  final List<NotificationModel> notifications;

  const NotificationRefreshing({required this.notifications});
}
