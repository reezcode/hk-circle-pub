// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'recap_invoice_project_response.freezed.dart';
part 'recap_invoice_project_response.g.dart';

@freezed
class RecapInvoiceProjectResponse with _$RecapInvoiceProjectResponse {
  const factory RecapInvoiceProjectResponse({
    @JsonKey(name: "data") List<Datum>? data,
    @JsonKey(name: "success") bool? success,
  }) = _RecapInvoiceProjectResponse;

  factory RecapInvoiceProjectResponse.fromJson(Map<String, dynamic> json) =>
      _$RecapInvoiceProjectResponseFromJson(json);
}

@freezed
class Datum with _$Datum {
  const factory Datum({
    @JsonKey(name: "nomor_proyek") String? nomorProyek,
    @JsonKey(name: "nama_proyek") String? namaProyek,
    @JsonKey(name: "alamat") String? alamat,
    @JsonKey(name: "total_park_invoice") dynamic totalParkInvoice,
    @JsonKey(name: "total_post_invoice") dynamic totalPostInvoice,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}
