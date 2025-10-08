import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_log_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/repositories/invoice_detail_repository.dart';

@Repository()
class GetInvoiceLogUsecase {
  @Autowired()
  late InvoiceDetailRepository repository;

  Future<InvoiceLogModel> call(String projectId, String type) async {
    return await repository.getInvoiceLog(projectId, type);
  }
}
