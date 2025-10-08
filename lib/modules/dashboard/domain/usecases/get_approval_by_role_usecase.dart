import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/domain/models/approval_by_role_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetApprovalByRoleUseCase {
  @Autowired()
  late DashboardRepository repository;

  Future<ApprovalByRoleModel> call() {
    return repository.getApprovalByRole();
  }
}
