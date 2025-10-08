import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/config/endpoint.dart';
import 'package:hk_circle/core/network/rs_api.dart';
import 'package:hk_circle/modules/document_preview/data/entities/verify_document_request.dart';
import 'package:hk_circle/modules/document_preview/data/entities/verify_document_response.dart';

@DataSource()
class DocumentVerificationDataSource with DiCore {
  Future<VerifyDocumentResponse> verifyDocument(
    VerifyDocumentRequest request,
  ) async {
    final res = await get<RsAPI>().post<VerifyDocumentResponse>(
      endpoint: Endpoint.setValidityDocument,
      data: request.toJson(),
      fromJson: (json) => VerifyDocumentResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }
}
