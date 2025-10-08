// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_invoice_summary_response.freezed.dart';
part 'park_invoice_summary_response.g.dart';

@freezed
class ParkInvoiceSummaryResponse with _$ParkInvoiceSummaryResponse {
  const factory ParkInvoiceSummaryResponse({
    @JsonKey(name: "data") ParkInvoiceSummaryData? data,
    @JsonKey(name: "success") bool? success,
  }) = _ParkInvoiceSummaryResponse;

  factory ParkInvoiceSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$ParkInvoiceSummaryResponseFromJson(json);
}

@freezed
class ParkInvoiceSummaryData with _$ParkInvoiceSummaryData {
  const factory ParkInvoiceSummaryData({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "uncompleted") int? uncompleted,
    @JsonKey(name: "completed") int? completed,
  }) = _ParkInvoiceSummaryData;

  factory ParkInvoiceSummaryData.fromJson(Map<String, dynamic> json) =>
      _$ParkInvoiceSummaryDataFromJson(json);
}
