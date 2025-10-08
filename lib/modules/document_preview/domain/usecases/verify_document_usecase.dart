import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';
import 'package:hk_circle/modules/document_preview/domain/repositories/document_verification_repository.dart';

@UseCase()
class VerifyDocumentUseCase {
  @Autowired()
  late DocumentVerificationRepository repository;

  Future<bool> call({
    required int invoiceId,
    required String nama,
    required DocumentVerificationStatus status,
  }) async {
    return await repository.verifyDocument(
      invoiceId: invoiceId,
      nama: nama,
      status: status,
    );
  }
}
