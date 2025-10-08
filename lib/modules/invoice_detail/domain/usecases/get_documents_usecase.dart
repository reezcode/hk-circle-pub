import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/repositories/invoice_detail_repository.dart';

@UseCase()
class GetDocumentsUsecase {
  @Autowired()
  late InvoiceDetailRepository repository;

  Future<List<DocumentModel>> call(String projectId, String type) {
    return repository.getDocuments(projectId, type);
  }
}
