// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_document_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceDocumentResponseImpl _$$InvoiceDocumentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InvoiceDocumentResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DocumentResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$InvoiceDocumentResponseImplToJson(
        _$InvoiceDocumentResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$DocumentResponseImpl _$$DocumentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DocumentResponseImpl(
      nama: json['nama'] as String?,
      file: json['file'] == null
          ? null
          : DocumentFileResponse.fromJson(json['file'] as Map<String, dynamic>),
      ada: (json['ada'] as num?)?.toInt(),
      statusValid: (json['status_valid'] as num?)?.toInt(),
      markedByName: json['marked_by_name'] as String?,
      markedAt: json['marked_at'] == null
          ? null
          : DateTime.parse(json['marked_at'] as String),
    );

Map<String, dynamic> _$$DocumentResponseImplToJson(
        _$DocumentResponseImpl instance) =>
    <String, dynamic>{
      'nama': instance.nama,
      'file': instance.file,
      'ada': instance.ada,
      'status_valid': instance.statusValid,
      'marked_by_name': instance.markedByName,
      'marked_at': instance.markedAt?.toIso8601String(),
    };

_$DocumentFileResponseImpl _$$DocumentFileResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DocumentFileResponseImpl(
      ext: json['ext'] as String?,
      url: json['url'] as String?,
      filename: json['filename'] as String?,
    );

Map<String, dynamic> _$$DocumentFileResponseImplToJson(
        _$DocumentFileResponseImpl instance) =>
    <String, dynamic>{
      'ext': instance.ext,
      'url': instance.url,
      'filename': instance.filename,
    };
