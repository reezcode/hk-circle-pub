// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approval_by_role_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApprovalByRoleResponseImpl _$$ApprovalByRoleResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ApprovalByRoleResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$ApprovalByRoleResponseImplToJson(
        _$ApprovalByRoleResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$DatumImpl _$$DatumImplFromJson(Map<String, dynamic> json) => _$DatumImpl(
      nama: json['nama'] as String?,
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DatumImplToJson(_$DatumImpl instance) =>
    <String, dynamic>{
      'nama': instance.nama,
      'total': instance.total,
    };
