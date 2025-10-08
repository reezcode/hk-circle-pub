// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_invoice_summary_response.freezed.dart';
part 'post_invoice_summary_response.g.dart';

@freezed
class PostInvoiceSummaryResponse with _$PostInvoiceSummaryResponse {
  const factory PostInvoiceSummaryResponse({
    @JsonKey(name: "data") PostInvoiceSummaryData? data,
    @JsonKey(name: "success") bool? success,
  }) = _PostInvoiceSummaryResponse;

  factory PostInvoiceSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$PostInvoiceSummaryResponseFromJson(json);
}

@freezed
class PostInvoiceSummaryData with _$PostInvoiceSummaryData {
  const factory PostInvoiceSummaryData({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "uncompleted") int? uncompleted,
    @JsonKey(name: "completed") int? completed,
  }) = _PostInvoiceSummaryData;

  factory PostInvoiceSummaryData.fromJson(Map<String, dynamic> json) =>
      _$PostInvoiceSummaryDataFromJson(json);
}
