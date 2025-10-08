import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    @JsonKey(name: "success") bool? success,
    @JsonKey(name: "user") User? user,
    @JsonKey(name: "token") String? token,
    @JsonKey(name: "user_access") UserAccess? userAccess,
    @JsonKey(name: "message") String? message,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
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
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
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
