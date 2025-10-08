import 'package:hk_circle/modules/invoice_detail/domain/models/document_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_detail_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_log_model.dart';

abstract class InvoiceDetailRepository {
  Future<InvoiceDetailModel> getProjectDetail(String projectId, String type);
  Future<bool> verifyDocument(String documentId);
  Future<bool> rejectDocument(String documentId, String reason);
  Future<List<DocumentModel>> getDocuments(String projectId, String type);
  Future<InvoiceLogModel> getInvoiceLog(String projectId, String type);
}
