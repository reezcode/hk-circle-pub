// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_document_response.freezed.dart';
part 'invoice_document_response.g.dart';

@freezed
class InvoiceDocumentResponse with _$InvoiceDocumentResponse {
  const factory InvoiceDocumentResponse({
    @JsonKey(name: "data") List<DocumentResponse>? data,
    @JsonKey(name: "success") bool? success,
  }) = _InvoiceDocumentResponse;

  factory InvoiceDocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDocumentResponseFromJson(json);
}

@freezed
class DocumentResponse with _$DocumentResponse {
  const factory DocumentResponse({
    @JsonKey(name: "nama") String? nama,
    @JsonKey(name: "file") DocumentFileResponse? file,
    @JsonKey(name: "ada") int? ada,
    @JsonKey(name: "status_valid") int? statusValid,
    @JsonKey(name: "marked_by_name") String? markedByName,
    @JsonKey(name: "marked_at") DateTime? markedAt,
  }) = _DocumentResponse;

  factory DocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentResponseFromJson(json);
}

@freezed
class DocumentFileResponse with _$DocumentFileResponse {
  const factory DocumentFileResponse({
    @JsonKey(name: "ext") String? ext,
    @JsonKey(name: "url") String? url,
    @JsonKey(name: "filename") String? filename,
  }) = _DocumentFileResponse;

  factory DocumentFileResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentFileResponseFromJson(json);
}
