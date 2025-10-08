import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetRecapInvoiceUseCase {
  @Autowired()
  late DashboardRepository repository;

  Future<RecapInvoiceModel> call() {
    return repository.getRecapInvoice();
  }
}
