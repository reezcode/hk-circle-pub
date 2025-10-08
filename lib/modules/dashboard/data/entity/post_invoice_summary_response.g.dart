// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_invoice_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostInvoiceSummaryResponseImpl _$$PostInvoiceSummaryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PostInvoiceSummaryResponseImpl(
      data: json['data'] == null
          ? null
          : PostInvoiceSummaryData.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$PostInvoiceSummaryResponseImplToJson(
        _$PostInvoiceSummaryResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$PostInvoiceSummaryDataImpl _$$PostInvoiceSummaryDataImplFromJson(
        Map<String, dynamic> json) =>
    _$PostInvoiceSummaryDataImpl(
      total: (json['total'] as num?)?.toInt(),
      uncompleted: (json['uncompleted'] as num?)?.toInt(),
      completed: (json['completed'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PostInvoiceSummaryDataImplToJson(
        _$PostInvoiceSummaryDataImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'uncompleted': instance.uncompleted,
      'completed': instance.completed,
    };
