// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_log_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceLogResponseImpl _$$InvoiceLogResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InvoiceLogResponseImpl(
      lastUpdatedAt: json['last_updated_at'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => InvoiceLogItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$InvoiceLogResponseImplToJson(
        _$InvoiceLogResponseImpl instance) =>
    <String, dynamic>{
      'last_updated_at': instance.lastUpdatedAt,
      'data': instance.data,
      'success': instance.success,
    };

_$InvoiceLogItemEntityImpl _$$InvoiceLogItemEntityImplFromJson(
        Map<String, dynamic> json) =>
    _$InvoiceLogItemEntityImpl(
      id: (json['id'] as num?)?.toInt(),
      message: json['message'] as String?,
      messageTgl: json['message_tgl'] as String?,
      messageBy: json['message_by'] as String?,
      nama: json['nama'] as String?,
      tipeSubModul: json['tipe_sub_modul'] as String?,
      status: (json['status'] as num?)?.toInt(),
      tipeActivity: json['tipe_activity'] as String?,
      tanggal: json['tanggal'] as String?,
      statusTipeActivity: json['status_tipe_activity'] as String?,
    );

Map<String, dynamic> _$$InvoiceLogItemEntityImplToJson(
        _$InvoiceLogItemEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'message_tgl': instance.messageTgl,
      'message_by': instance.messageBy,
      'nama': instance.nama,
      'tipe_sub_modul': instance.tipeSubModul,
      'status': instance.status,
      'tipe_activity': instance.tipeActivity,
      'tanggal': instance.tanggal,
      'status_tipe_activity': instance.statusTipeActivity,
    };
