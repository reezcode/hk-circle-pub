// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'recap_invoice_response.freezed.dart';
part 'recap_invoice_response.g.dart';

@freezed
class RecapInvoiceResponse with _$RecapInvoiceResponse {
  const factory RecapInvoiceResponse({
    @JsonKey(name: "data") List<Datum>? data,
    @JsonKey(name: "success") bool? success,
  }) = _RecapInvoiceResponse;

  factory RecapInvoiceResponse.fromJson(Map<String, dynamic> json) =>
      _$RecapInvoiceResponseFromJson(json);
}

@freezed
class Datum with _$Datum {
  const factory Datum({
    @JsonKey(name: "park_invoice") Invoice? parkInvoice,
    @JsonKey(name: "post_invoice") Invoice? postInvoice,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}

@freezed
class Invoice with _$Invoice {
  const factory Invoice({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "verified") int? verified,
    @JsonKey(name: "unverified") int? unverified,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);
}
