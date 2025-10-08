import 'package:dire_di_flutter/dire_di.dart';

import '../models/notification_model.dart';
import '../repositories/dashboard_repository.dart';

@Repository()
class GetNotificationsUsecase {
  @Autowired()
  late DashboardRepository repository;

  Future<List<NotificationModel>> call() async {
    return await repository.getNotifications();
  }
}
