import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/data/sources/invoice_detail_datasource.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_detail_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_log_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/repositories/invoice_detail_repository.dart';

@Repository()
class InvoiceDetailRepositoryImpl implements InvoiceDetailRepository {
  @Autowired()
  late InvoiceDetailDatasource remoteDataSource;

  @override
  Future<InvoiceDetailModel> getProjectDetail(
      String projectId, String type) async {
    final entity = await remoteDataSource.getProjectDetail(projectId, type);
    return InvoiceDetailModel.fromEntity(entity);
  }

  @override
  Future<bool> verifyDocument(String documentId) async {
    return await remoteDataSource.verifyDocument(documentId);
  }

  @override
  Future<bool> rejectDocument(String documentId, String reason) async {
    return await remoteDataSource.rejectDocument(documentId, reason);
  }

  @override
  Future<List<DocumentModel>> getDocuments(
      String projectId, String type) async {
    final entities = await remoteDataSource.getDocuments(projectId, type);
    return entities.data
            ?.map((entity) => DocumentModel.fromEntity(entity))
            .toList() ??
        [];
  }

  @override
  Future<InvoiceLogModel> getInvoiceLog(String projectId, String type) async {
    final entity = await remoteDataSource.getInvoiceLog(projectId, type);
    return InvoiceLogModel.fromEntity(entity);
  }
}
