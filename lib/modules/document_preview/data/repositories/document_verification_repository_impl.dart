import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/document_preview/data/entities/verify_document_request.dart';
import 'package:hk_circle/modules/document_preview/data/sources/document_verification_datasource.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';
import 'package:hk_circle/modules/document_preview/domain/repositories/document_verification_repository.dart';

@Repository()
class DocumentVerificationRepositoryImpl
    implements DocumentVerificationRepository {
  @Autowired()
  late DocumentVerificationDataSource dataSource;

  @override
  Future<bool> verifyDocument({
    required int invoiceId,
    required String nama,
    required DocumentVerificationStatus status,
  }) async {
    try {
      final request = VerifyDocumentRequest(
        id: invoiceId,
        nama: nama,
        statusValid: status.toInt(),
      );

      final response = await dataSource.verifyDocument(request);
      return response.success ?? false;
    } catch (e) {
      throw Exception('Failed to verify document: $e');
    }
  }

  @override
  Future<DocumentVerificationModel> getDocumentStatus({
    required String documentId,
    required String documentTitle,
  }) async {
    // For now, return a default model
    // This would be implemented if there's a separate API to get document status
    return DocumentVerificationModel(
      documentId: documentId,
      documentTitle: documentTitle,
      status: DocumentVerificationStatus.pending,
    );
  }
}
