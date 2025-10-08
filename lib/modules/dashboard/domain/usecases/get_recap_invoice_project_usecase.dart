import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_project_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetRecapInvoiceProjectUseCase {
  @Autowired()
  late DashboardRepository repository;

  Future<RecapInvoiceProjectModel> call({
    String? searchQuery,
    String? division,
  }) {
    return repository.getRecapInvoiceProject(
      searchQuery: searchQuery,
      division: division,
    );
  }
}
