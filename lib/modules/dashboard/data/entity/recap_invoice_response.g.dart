// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recap_invoice_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecapInvoiceResponseImpl _$$RecapInvoiceResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RecapInvoiceResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$RecapInvoiceResponseImplToJson(
        _$RecapInvoiceResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$DatumImpl _$$DatumImplFromJson(Map<String, dynamic> json) => _$DatumImpl(
      parkInvoice: json['park_invoice'] == null
          ? null
          : Invoice.fromJson(json['park_invoice'] as Map<String, dynamic>),
      postInvoice: json['post_invoice'] == null
          ? null
          : Invoice.fromJson(json['post_invoice'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DatumImplToJson(_$DatumImpl instance) =>
    <String, dynamic>{
      'park_invoice': instance.parkInvoice,
      'post_invoice': instance.postInvoice,
    };

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      total: (json['total'] as num?)?.toInt(),
      verified: (json['verified'] as num?)?.toInt(),
      unverified: (json['unverified'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'verified': instance.verified,
      'unverified': instance.unverified,
    };
