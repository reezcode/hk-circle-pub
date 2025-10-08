import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_detail_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/repositories/invoice_detail_repository.dart';

@UseCase()
class GetProjectDetailUseCase {
  @Autowired()
  late InvoiceDetailRepository repository;

  Future<InvoiceDetailModel> call(String projectId, String type) {
    return repository.getProjectDetail(projectId, type);
  }
}
