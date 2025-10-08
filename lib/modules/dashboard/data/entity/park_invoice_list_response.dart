// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_invoice_list_response.freezed.dart';
part 'park_invoice_list_response.g.dart';

@freezed
class ParkInvoiceListResponse with _$ParkInvoiceListResponse {
  const factory ParkInvoiceListResponse({
    @JsonKey(name: 'data') List<ParkInvoiceItemResponse>? data,
    @JsonKey(name: 'total') int? total,
    @JsonKey(name: 'totalPage') int? totalPage,
    @JsonKey(name: 'success') bool? success,
  }) = _ParkInvoiceListResponse;

  factory ParkInvoiceListResponse.fromJson(Map<String, dynamic> json) =>
      _$ParkInvoiceListResponseFromJson(json);
}

@freezed
class ParkInvoiceItemResponse with _$ParkInvoiceItemResponse {
  const factory ParkInvoiceItemResponse({
    @JsonKey(name: 'id') dynamic id,
    @JsonKey(name: 'status_input') dynamic statusInput,
    @JsonKey(name: 'jenis_kontrak') dynamic jenisKontrak,
    @JsonKey(name: 'divisi_user') dynamic divisiUser,
    @JsonKey(name: 'divisi_kode') dynamic divisiKode,
    @JsonKey(name: 'nama_divisi') dynamic namaDivisi,
    @JsonKey(name: 'no_spk') dynamic noSpk,
    @JsonKey(name: 'no_bap') dynamic noBap,
    @JsonKey(name: 'nama_perusahaan') dynamic namaPerusahaan,
    @JsonKey(name: 'id_pengendalian_subkon') dynamic idPengendalianSubkon,
    @JsonKey(name: 'id_lelang') dynamic idLelang,
    @JsonKey(name: 'urutan') dynamic urutan,
    @JsonKey(name: 'kelengkapan_partner') dynamic kelengkapanPartner,
    @JsonKey(name: 'status_kelengkapan_partner')
    dynamic statusKelengkapanPartner,
    @JsonKey(name: 'kelengkapan_sam') dynamic kelengkapanSam,
    @JsonKey(name: 'status_kelengkapan_sam') dynamic statusKelengkapanSam,
    @JsonKey(name: 'kelengkapan_kapro') dynamic kelengkapanKapro,
    @JsonKey(name: 'status_kelengkapan_kapro') dynamic statusKelengkapanKapro,
    @JsonKey(name: 'verifikasi_operasi') dynamic verifikasiOperasi,
    @JsonKey(name: 'status_verifikasi_operasi') dynamic statusVerifikasiOperasi,
    @JsonKey(name: 'label_verifikasi_operasi') dynamic labelVerifikasiOperasi,
    @JsonKey(name: 'username_verifikator_operasi')
    dynamic usernameVerifikatorOperasi,
    @JsonKey(name: 'nama_verifikator_operasi') dynamic namaVerifikatorOperasi,
    @JsonKey(name: 'verifikasi_procurement') dynamic verifikasiProcurement,
    @JsonKey(name: 'status_verifikasi_procurement')
    dynamic statusVerifikasiProcurement,
    @JsonKey(name: 'label_verifikasi_procurement')
    dynamic labelVerifikasiProcurement,
    @JsonKey(name: 'username_verifikator_procurement')
    dynamic usernameVerifikatorProcurement,
    @JsonKey(name: 'nama_verifikator_procurement')
    dynamic namaVerifikatorProcurement,
    @JsonKey(name: 'verifikasi_keuangan') dynamic verifikasiKeuangan,
    @JsonKey(name: 'status_verifikasi_keuangan')
    dynamic statusVerifikasiKeuangan,
    @JsonKey(name: 'label_verifikasi_keuangan') dynamic labelVerifikasiKeuangan,
    @JsonKey(name: 'username_verifikator_keuangan')
    dynamic usernameVerifikatorKeuangan,
    @JsonKey(name: 'nama_verifikator_keuangan') dynamic namaVerifikatorKeuangan,
    @JsonKey(name: 'verifikasi_svp') dynamic verifikasiSvp,
    @JsonKey(name: 'status_verifikasi_svp') dynamic statusVerifikasiSvp,
    @JsonKey(name: 'label_verifikasi_svp') dynamic labelVerifikasiSvp,
    @JsonKey(name: 'username_verifikator_svp') dynamic usernameVerifikatorSvp,
    @JsonKey(name: 'nama_verifikator_svp') dynamic namaVerifikatorSvp,
    @JsonKey(name: 'verifikasi_evp') dynamic verifikasiEvp,
    @JsonKey(name: 'status_verifikasi_evp') dynamic statusVerifikasiEvp,
    @JsonKey(name: 'label_verifikasi_evp') dynamic labelVerifikasiEvp,
    @JsonKey(name: 'username_verifikator_evp') dynamic usernameVerifikatorEvp,
    @JsonKey(name: 'nama_verifikator_evp') dynamic namaVerifikatorEvp,
    @JsonKey(name: 'nama_proyek') dynamic namaProyek,
    @JsonKey(name: 'nilai') dynamic nilai,
    @JsonKey(name: 'status_park_invoice') dynamic statusParkInvoice,
    @JsonKey(name: 'label_park_invoice') dynamic labelParkInvoice,
    @JsonKey(name: 'milestones') List<MilestoneResponse>? milestones,
    @JsonKey(name: 'can_verify') dynamic canVerify,
  }) = _ParkInvoiceItemResponse;

  factory ParkInvoiceItemResponse.fromJson(Map<String, dynamic> json) =>
      _$ParkInvoiceItemResponseFromJson(json);
}

@freezed
class MilestoneResponse with _$MilestoneResponse {
  const factory MilestoneResponse({
    @JsonKey(name: 'label') dynamic label,
    @JsonKey(name: 'status') dynamic status,
    @JsonKey(name: 'posisi_saat_ini') dynamic posisiSaatIni,
  }) = _MilestoneResponse;

  factory MilestoneResponse.fromJson(Map<String, dynamic> json) =>
      _$MilestoneResponseFromJson(json);
}
