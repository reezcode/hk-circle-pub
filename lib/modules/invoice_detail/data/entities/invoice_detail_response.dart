// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hk_circle/modules/dashboard/data/entity/park_invoice_list_response.dart';

part 'invoice_detail_response.freezed.dart';
part 'invoice_detail_response.g.dart';

@freezed
class InvoiceDetailResponse with _$InvoiceDetailResponse {
  const factory InvoiceDetailResponse({
    @JsonKey(name: "data") Data? data,
    @JsonKey(name: "success") bool? success,
  }) = _InvoiceDetailResponse;

  factory InvoiceDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceDetailResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "nama_proyek") dynamic namaProyek,
    @JsonKey(name: "no_spk") String? noSpk,
    @JsonKey(name: "no_bap") String? noBap,
    @JsonKey(name: "nama_perusahaan") String? namaPerusahaan,
    @JsonKey(name: "status_input") int? statusInput,
    @JsonKey(name: "jenis_kontrak") String? jenisKontrak,
    @JsonKey(name: "divisi_user") String? divisiUser,
    @JsonKey(name: "nama_divisi") String? namaDivisi,
    @JsonKey(name: "id_kontrak_baru") int? idKontrakBaru,
    @JsonKey(name: "id_lelang") int? idLelang,
    @JsonKey(name: "status_kontrak") int? statusKontrak,
    @JsonKey(name: "no_kontrak") String? noKontrak,
    @JsonKey(name: "id_pengendalian_subkon") int? idPengendalianSubkon,
    @JsonKey(name: "nilai") int? nilai,
    @JsonKey(name: "cara_pembayaran") dynamic caraPembayaran,
    @JsonKey(name: "id_rek_deb") dynamic idRekDeb,
    @JsonKey(name: "rekening_debet") dynamic rekeningDebet,
    @JsonKey(name: "nomor_proyek") String? nomorProyek,
    @JsonKey(name: "tanggal_input") DateTime? tanggalInput,
    @JsonKey(name: "kota") dynamic kota,
    @JsonKey(name: "kelengkapan_partner") int? kelengkapanPartner,
    @JsonKey(name: "realisasi") String? realisasi,
    @JsonKey(name: "verifications") List<Verification>? verifications,
    @JsonKey(name: "document_recap") DocumentRecap? documentRecap,
    @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
    @JsonKey(name: "can_verify") bool? canVerify,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class DocumentRecap with _$DocumentRecap {
  const factory DocumentRecap({
    @JsonKey(name: "unmarked") int? unmarked,
    @JsonKey(name: "valid") int? valid,
    @JsonKey(name: "not_valid") int? notValid,
  }) = _DocumentRecap;

  factory DocumentRecap.fromJson(Map<String, dynamic> json) =>
      _$DocumentRecapFromJson(json);
}

@freezed
class Verification with _$Verification {
  const factory Verification({
    @JsonKey(name: "step") String? step,
    @JsonKey(name: "status") dynamic status,
    @JsonKey(name: "label") dynamic label,
    @JsonKey(name: "verifikator") dynamic verifikator,
  }) = _Verification;

  factory Verification.fromJson(Map<String, dynamic> json) =>
      _$VerificationFromJson(json);
}
