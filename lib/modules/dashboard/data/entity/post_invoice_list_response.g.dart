// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_invoice_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostInvoiceListResponseImpl _$$PostInvoiceListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PostInvoiceListResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              PostInvoiceItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      totalPage: (json['totalPage'] as num?)?.toInt(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$PostInvoiceListResponseImplToJson(
        _$PostInvoiceListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'totalPage': instance.totalPage,
      'success': instance.success,
    };

_$PostInvoiceItemResponseImpl _$$PostInvoiceItemResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PostInvoiceItemResponseImpl(
      id: (json['id'] as num?)?.toInt(),
      statusInput: (json['status_input'] as num?)?.toInt(),
      jenisKontrak: json['jenis_kontrak'] as String?,
      divisiUser: json['divisi_user'] as String?,
      namaDivisi: json['nama_divisi'] as String?,
      namaProyek: json['nama_proyek'],
      divisiKode: json['divisi_kode'] as String?,
      noBap: json['no_bap'] as String?,
      namaPerusahaan: json['nama_perusahaan'] as String?,
      idPengendalianSubkon: (json['id_pengendalian_subkon'] as num?)?.toInt(),
      statusPostInvoice: json['status_post_invoice'] as String?,
      labelPostInvoice: json['label_post_invoice'] as String?,
      canVerify: json['can_verify'] as bool?,
      nilai: (json['nilai'] as num?)?.toInt(),
      milestones: (json['milestones'] as List<dynamic>?)
          ?.map((e) =>
              PostInvoiceMilestoneResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PostInvoiceItemResponseImplToJson(
        _$PostInvoiceItemResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status_input': instance.statusInput,
      'jenis_kontrak': instance.jenisKontrak,
      'divisi_user': instance.divisiUser,
      'nama_divisi': instance.namaDivisi,
      'nama_proyek': instance.namaProyek,
      'divisi_kode': instance.divisiKode,
      'no_bap': instance.noBap,
      'nama_perusahaan': instance.namaPerusahaan,
      'id_pengendalian_subkon': instance.idPengendalianSubkon,
      'status_post_invoice': instance.statusPostInvoice,
      'label_post_invoice': instance.labelPostInvoice,
      'can_verify': instance.canVerify,
      'nilai': instance.nilai,
      'milestones': instance.milestones,
    };

_$PostInvoiceMilestoneResponseImpl _$$PostInvoiceMilestoneResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PostInvoiceMilestoneResponseImpl(
      label: json['label'],
      status: json['status'],
      posisiSaatIni: json['posisi_saat_ini'],
    );

Map<String, dynamic> _$$PostInvoiceMilestoneResponseImplToJson(
        _$PostInvoiceMilestoneResponseImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'status': instance.status,
      'posisi_saat_ini': instance.posisiSaatIni,
    };
