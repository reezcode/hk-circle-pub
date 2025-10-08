import 'notification_item_entity.dart';

class NotificationResponse {
  final List<NotificationItemEntity> data;
  final bool success;

  const NotificationResponse({
    required this.data,
    required this.success,
  });

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      data: (json['data'] as List)
          .map((item) => NotificationItemEntity.fromJson(item))
          .toList(),
      success: json['success'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((item) => item.toJson()).toList(),
      'success': success,
    };
  }
}
