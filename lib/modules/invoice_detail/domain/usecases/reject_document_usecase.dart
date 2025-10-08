import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/domain/repositories/invoice_detail_repository.dart';

@UseCase()
class RejectDocumentUseCase {
  @Autowired()
  late InvoiceDetailRepository repository;

  Future<bool> call(String documentId, String reason) {
    return repository.rejectDocument(documentId, reason);
  }
}
