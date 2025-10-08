import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/config/endpoint.dart';
import 'package:hk_circle/core/network/rs_api.dart';
import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_detail_response.dart';
import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_document_response.dart';
import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_log_response.dart';

@DataSource()
class InvoiceDetailDatasource with DiCore {
  Future<InvoiceDetailResponse> getProjectDetail(
      String projectId, String type) async {
    final res = await get<RsAPI>().fetch<InvoiceDetailResponse>(
      endpoint: Endpoint.invoiceDetail(projectId, type),
      fromJson: (json) => InvoiceDetailResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<bool> verifyDocument(String documentId) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> rejectDocument(String documentId, String reason) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<InvoiceDocumentResponse> getDocuments(
      String projectId, String type) async {
    final res = await get<RsAPI>().fetch<InvoiceDocumentResponse>(
      endpoint: Endpoint.invoiceDocument(projectId, type),
      fromJson: (json) => InvoiceDocumentResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<InvoiceLogResponse> getInvoiceLog(
      String projectId, String type) async {
    final res = await get<RsAPI>().fetch<InvoiceLogResponse>(
      endpoint: Endpoint.invoiceLog(projectId, type),
      fromJson: (json) => InvoiceLogResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }
}
