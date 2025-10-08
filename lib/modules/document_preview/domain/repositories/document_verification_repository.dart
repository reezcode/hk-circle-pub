import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';

abstract class DocumentVerificationRepository {
  Future<bool> verifyDocument({
    required int invoiceId,
    required String nama,
    required DocumentVerificationStatus status,
  });

  Future<DocumentVerificationModel> getDocumentStatus({
    required String documentId,
    required String documentTitle,
  });
}
