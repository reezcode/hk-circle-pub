import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetParkInvoiceListUsecase {
  @Autowired()
  late DashboardRepository repository;

  Future<ParkInvoiceListModel> call(
      String id, ParkInvoiceListRequest request) async {
    return await repository.getParkInvoiceList(id, request);
  }
}
