// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserResponseImpl _$$UserResponseImplFromJson(Map<String, dynamic> json) =>
    _$UserResponseImpl(
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      userAccess: json['user_access'] == null
          ? null
          : UserAccess.fromJson(json['user_access'] as Map<String, dynamic>),
      unverifiedParkInvoice: (json['unverified_park_invoice'] as num?)?.toInt(),
      unverifiedPostInvoice: (json['unverified_post_invoice'] as num?)?.toInt(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$UserResponseImplToJson(_$UserResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'user_access': instance.userAccess,
      'unverified_park_invoice': instance.unverifiedParkInvoice,
      'unverified_post_invoice': instance.unverifiedPostInvoice,
      'success': instance.success,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
      id: (json['id'] as num?)?.toInt(),
      userName: json['user_name'] as String?,
      nama: json['nama'] as String?,
      kodeUnitKerja: json['kode_unit_kerja'],
      kodeJabatan: json['kode_jabatan'],
      divisiKode: json['divisi_kode'] as String?,
      tipeUser: (json['tipe_user'] as num?)?.toInt(),
      namaJabatan: json['nama_jabatan'] as String?,
      email: json['email'] as String?,
      phone: json['phone'],
      mobilePhone: json['mobile_phone'],
      alamat: json['alamat'],
    );

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
      'nama': instance.nama,
      'kode_unit_kerja': instance.kodeUnitKerja,
      'kode_jabatan': instance.kodeJabatan,
      'divisi_kode': instance.divisiKode,
      'tipe_user': instance.tipeUser,
      'nama_jabatan': instance.namaJabatan,
      'email': instance.email,
      'phone': instance.phone,
      'mobile_phone': instance.mobilePhone,
      'alamat': instance.alamat,
    };

_$UserAccessImpl _$$UserAccessImplFromJson(Map<String, dynamic> json) =>
    _$UserAccessImpl(
      id: (json['id'] as num?)?.toInt(),
      namaJabatan: json['nama_jabatan'] as String?,
      spbMAuth: json['spb_m_auth'] as String?,
      poMAuth: json['po_m_auth'] as String?,
      penerimaanMAuth: json['penerimaan_m_auth'] as String?,
      pengeluaranMAuth: json['pengeluaran_m_auth'] as String?,
      tipeJabatan: json['tipe_jabatan'] as String?,
      pengendalianSubkon: json['pengendalian_subkon'] as String?,
      parkInvoice: json['park_invoice'] as String?,
      postInvoice: json['post_invoice'] as String?,
      dbcr: json['dbcr'] as String?,
      dcr: json['dcr'] as String?,
      drt: json['drt'] as String?,
      drp: json['drp'] as String?,
      iCatalog: json['i_catalog'] as String?,
      cCatalog: json['c_catalog'] as String?,
      pengumumanPemenang: json['pengumuman_pemenang'] as String?,
      infoLelang: json['info_lelang'] as String?,
      eauction: json['eauction'] as String?,
      evaluasi: json['evaluasi'] as String?,
      daftarKontrak: json['daftar_kontrak'] as String?,
      divisiDo: json['divisi_do'],
    );

Map<String, dynamic> _$$UserAccessImplToJson(_$UserAccessImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_jabatan': instance.namaJabatan,
      'spb_m_auth': instance.spbMAuth,
      'po_m_auth': instance.poMAuth,
      'penerimaan_m_auth': instance.penerimaanMAuth,
      'pengeluaran_m_auth': instance.pengeluaranMAuth,
      'tipe_jabatan': instance.tipeJabatan,
      'pengendalian_subkon': instance.pengendalianSubkon,
      'park_invoice': instance.parkInvoice,
      'post_invoice': instance.postInvoice,
      'dbcr': instance.dbcr,
      'dcr': instance.dcr,
      'drt': instance.drt,
      'drp': instance.drp,
      'i_catalog': instance.iCatalog,
      'c_catalog': instance.cCatalog,
      'pengumuman_pemenang': instance.pengumumanPemenang,
      'info_lelang': instance.infoLelang,
      'eauction': instance.eauction,
      'evaluasi': instance.evaluasi,
      'daftar_kontrak': instance.daftarKontrak,
      'divisi_do': instance.divisiDo,
    };
