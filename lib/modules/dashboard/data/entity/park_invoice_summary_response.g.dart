// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'park_invoice_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ParkInvoiceSummaryResponseImpl _$$ParkInvoiceSummaryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ParkInvoiceSummaryResponseImpl(
      data: json['data'] == null
          ? null
          : ParkInvoiceSummaryData.fromJson(
              json['data'] as Map<String, dynamic>),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$ParkInvoiceSummaryResponseImplToJson(
        _$ParkInvoiceSummaryResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$ParkInvoiceSummaryDataImpl _$$ParkInvoiceSummaryDataImplFromJson(
        Map<String, dynamic> json) =>
    _$ParkInvoiceSummaryDataImpl(
      total: (json['total'] as num?)?.toInt(),
      uncompleted: (json['uncompleted'] as num?)?.toInt(),
      completed: (json['completed'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ParkInvoiceSummaryDataImplToJson(
        _$ParkInvoiceSummaryDataImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'uncompleted': instance.uncompleted,
      'completed': instance.completed,
    };
