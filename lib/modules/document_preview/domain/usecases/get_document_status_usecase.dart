import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';
import 'package:hk_circle/modules/document_preview/domain/repositories/document_verification_repository.dart';

@UseCase()
class GetDocumentStatusUseCase {
  @Autowired()
  late DocumentVerificationRepository repository;

  Future<DocumentVerificationModel> call({
    required String documentId,
    required String documentTitle,
  }) async {
    return await repository.getDocumentStatus(
      documentId: documentId,
      documentTitle: documentTitle,
    );
  }
}
