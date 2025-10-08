// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceDetailResponseImpl _$$InvoiceDetailResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InvoiceDetailResponseImpl(
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$InvoiceDetailResponseImplToJson(
        _$InvoiceDetailResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
      id: (json['id'] as num?)?.toInt(),
      namaProyek: json['nama_proyek'],
      noSpk: json['no_spk'] as String?,
      noBap: json['no_bap'] as String?,
      namaPerusahaan: json['nama_perusahaan'] as String?,
      statusInput: (json['status_input'] as num?)?.toInt(),
      jenisKontrak: json['jenis_kontrak'] as String?,
      divisiUser: json['divisi_user'] as String?,
      namaDivisi: json['nama_divisi'] as String?,
      idKontrakBaru: (json['id_kontrak_baru'] as num?)?.toInt(),
      idLelang: (json['id_lelang'] as num?)?.toInt(),
      statusKontrak: (json['status_kontrak'] as num?)?.toInt(),
      noKontrak: json['no_kontrak'] as String?,
      idPengendalianSubkon: (json['id_pengendalian_subkon'] as num?)?.toInt(),
      nilai: (json['nilai'] as num?)?.toInt(),
      caraPembayaran: json['cara_pembayaran'],
      idRekDeb: json['id_rek_deb'],
      rekeningDebet: json['rekening_debet'],
      nomorProyek: json['nomor_proyek'] as String?,
      tanggalInput: json['tanggal_input'] == null
          ? null
          : DateTime.parse(json['tanggal_input'] as String),
      kota: json['kota'],
      kelengkapanPartner: (json['kelengkapan_partner'] as num?)?.toInt(),
      realisasi: json['realisasi'] as String?,
      verifications: (json['verifications'] as List<dynamic>?)
          ?.map((e) => Verification.fromJson(e as Map<String, dynamic>))
          .toList(),
      documentRecap: json['document_recap'] == null
          ? null
          : DocumentRecap.fromJson(
              json['document_recap'] as Map<String, dynamic>),
      milestones: (json['milestones'] as List<dynamic>?)
          ?.map((e) => MilestoneResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      canVerify: json['can_verify'] as bool?,
    );

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nama_proyek': instance.namaProyek,
      'no_spk': instance.noSpk,
      'no_bap': instance.noBap,
      'nama_perusahaan': instance.namaPerusahaan,
      'status_input': instance.statusInput,
      'jenis_kontrak': instance.jenisKontrak,
      'divisi_user': instance.divisiUser,
      'nama_divisi': instance.namaDivisi,
      'id_kontrak_baru': instance.idKontrakBaru,
      'id_lelang': instance.idLelang,
      'status_kontrak': instance.statusKontrak,
      'no_kontrak': instance.noKontrak,
      'id_pengendalian_subkon': instance.idPengendalianSubkon,
      'nilai': instance.nilai,
      'cara_pembayaran': instance.caraPembayaran,
      'id_rek_deb': instance.idRekDeb,
      'rekening_debet': instance.rekeningDebet,
      'nomor_proyek': instance.nomorProyek,
      'tanggal_input': instance.tanggalInput?.toIso8601String(),
      'kota': instance.kota,
      'kelengkapan_partner': instance.kelengkapanPartner,
      'realisasi': instance.realisasi,
      'verifications': instance.verifications,
      'document_recap': instance.documentRecap,
      'milestones': instance.milestones,
      'can_verify': instance.canVerify,
    };

_$DocumentRecapImpl _$$DocumentRecapImplFromJson(Map<String, dynamic> json) =>
    _$DocumentRecapImpl(
      unmarked: (json['unmarked'] as num?)?.toInt(),
      valid: (json['valid'] as num?)?.toInt(),
      notValid: (json['not_valid'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DocumentRecapImplToJson(_$DocumentRecapImpl instance) =>
    <String, dynamic>{
      'unmarked': instance.unmarked,
      'valid': instance.valid,
      'not_valid': instance.notValid,
    };

_$VerificationImpl _$$VerificationImplFromJson(Map<String, dynamic> json) =>
    _$VerificationImpl(
      step: json['step'] as String?,
      status: json['status'],
      label: json['label'],
      verifikator: json['verifikator'],
    );

Map<String, dynamic> _$$VerificationImplToJson(_$VerificationImpl instance) =>
    <String, dynamic>{
      'step': instance.step,
      'status': instance.status,
      'label': instance.label,
      'verifikator': instance.verifikator,
    };
