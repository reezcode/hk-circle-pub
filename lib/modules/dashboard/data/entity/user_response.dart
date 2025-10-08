// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
class UserResponse with _$UserResponse {
  const factory UserResponse({
    @JsonKey(name: "data") Data? data,
    @JsonKey(name: "user_access") UserAccess? userAccess,
    @JsonKey(name: "unverified_park_invoice") int? unverifiedParkInvoice,
    @JsonKey(name: "unverified_post_invoice") int? unverifiedPostInvoice,
    @JsonKey(name: "success") bool? success,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "user_name") String? userName,
    @JsonKey(name: "nama") String? nama,
    @JsonKey(name: "kode_unit_kerja") dynamic kodeUnitKerja,
    @JsonKey(name: "kode_jabatan") dynamic kodeJabatan,
    @JsonKey(name: "divisi_kode") String? divisiKode,
    @JsonKey(name: "tipe_user") int? tipeUser,
    @JsonKey(name: "nama_jabatan") String? namaJabatan,
    @JsonKey(name: "email") String? email,
    @JsonKey(name: "phone") dynamic phone,
    @JsonKey(name: "mobile_phone") dynamic mobilePhone,
    @JsonKey(name: "alamat") dynamic alamat,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class UserAccess with _$UserAccess {
  const factory UserAccess({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "nama_jabatan") String? namaJabatan,
    @JsonKey(name: "spb_m_auth") String? spbMAuth,
    @JsonKey(name: "po_m_auth") String? poMAuth,
    @JsonKey(name: "penerimaan_m_auth") String? penerimaanMAuth,
    @JsonKey(name: "pengeluaran_m_auth") String? pengeluaranMAuth,
    @JsonKey(name: "tipe_jabatan") String? tipeJabatan,
    @JsonKey(name: "pengendalian_subkon") String? pengendalianSubkon,
    @JsonKey(name: "park_invoice") String? parkInvoice,
    @JsonKey(name: "post_invoice") String? postInvoice,
    @JsonKey(name: "dbcr") String? dbcr,
    @JsonKey(name: "dcr") String? dcr,
    @JsonKey(name: "drt") String? drt,
    @JsonKey(name: "drp") String? drp,
    @JsonKey(name: "i_catalog") String? iCatalog,
    @JsonKey(name: "c_catalog") String? cCatalog,
    @JsonKey(name: "pengumuman_pemenang") String? pengumumanPemenang,
    @JsonKey(name: "info_lelang") String? infoLelang,
    @JsonKey(name: "eauction") String? eauction,
    @JsonKey(name: "evaluasi") String? evaluasi,
    @JsonKey(name: "daftar_kontrak") String? daftarKontrak,
    @JsonKey(name: "divisi_do") dynamic divisiDo,
  }) = _UserAccess;

  factory UserAccess.fromJson(Map<String, dynamic> json) =>
      _$UserAccessFromJson(json);
}
