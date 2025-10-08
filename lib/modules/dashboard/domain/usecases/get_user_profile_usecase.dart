import 'package:dire_di_flutter/dire_di.dart';

import '../models/user_profile_model.dart';
import '../repositories/dashboard_repository.dart';

@UseCase()
class GetUserProfileUseCase {
  @Autowired()
  late DashboardRepository repository;

  Future<UserProfileModel> call() {
    return repository.getUserProfile();
  }
}
