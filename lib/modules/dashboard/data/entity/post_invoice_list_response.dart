// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_invoice_list_response.freezed.dart';
part 'post_invoice_list_response.g.dart';

@freezed
class PostInvoiceListResponse with _$PostInvoiceListResponse {
  const factory PostInvoiceListResponse({
    @JsonKey(name: 'data') List<PostInvoiceItemResponse>? data,
    @JsonKey(name: 'total') int? total,
    @JsonKey(name: 'totalPage') int? totalPage,
    @JsonKey(name: 'success') bool? success,
  }) = _PostInvoiceListResponse;

  factory PostInvoiceListResponse.fromJson(Map<String, dynamic> json) =>
      _$PostInvoiceListResponseFromJson(json);
}

@freezed
class PostInvoiceItemResponse with _$PostInvoiceItemResponse {
  const factory PostInvoiceItemResponse({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "status_input") int? statusInput,
    @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
    @JsonKey(name: "divisi_user") String? divisiUser,
    @JsonKey(name: "nama_divisi") String? namaDivisi,
    @JsonKey(name: "nama_proyek") dynamic namaProyek,
    @JsonKey(name: "divisi_kode") String? divisiKode,
    @JsonKey(name: "no_bap") String? noBap,
    @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
    @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
    @JsonKey(name: "status_post_invoice") String? statusPostInvoice,
    @JsonKey(name: "label_post_invoice") String? labelPostInvoice,
    @JsonKey(name: "can_verify") bool? canVerify,
    @JsonKey(name: "nilai") int? nilai,
    @JsonKey(name: "milestones") List<PostInvoiceMilestoneResponse>? milestones,
  }) = _PostInvoiceItemResponse;

  factory PostInvoiceItemResponse.fromJson(Map<String, dynamic> json) =>
      _$PostInvoiceItemResponseFromJson(json);
}

@freezed
class PostInvoiceMilestoneResponse with _$PostInvoiceMilestoneResponse {
  const factory PostInvoiceMilestoneResponse({
    @JsonKey(name: 'label') dynamic label,
    @JsonKey(name: 'status') dynamic status,
    @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni,
  }) = _PostInvoiceMilestoneResponse;

  factory PostInvoiceMilestoneResponse.fromJson(Map<String, dynamic> json) =>
      _$PostInvoiceMilestoneResponseFromJson(json);
}
