abstract class NotificationEvent {
  const NotificationEvent();
}

class LoadNotifications extends NotificationEvent {
  const LoadNotifications();
}

class RefreshNotifications extends NotificationEvent {
  const RefreshNotifications();
}
