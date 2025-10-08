import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetParkInvoiceSummaryUseCase {
  @Autowired()
  late DashboardRepository repository;

  Future<ParkInvoiceSummaryModel> call(String type) {
    return repository.getParkInvoiceSummary(type);
  }
}
