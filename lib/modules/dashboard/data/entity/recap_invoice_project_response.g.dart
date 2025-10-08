// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recap_invoice_project_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecapInvoiceProjectResponseImpl _$$RecapInvoiceProjectResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RecapInvoiceProjectResponseImpl(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Datum.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
    );

Map<String, dynamic> _$$RecapInvoiceProjectResponseImplToJson(
        _$RecapInvoiceProjectResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'success': instance.success,
    };

_$DatumImpl _$$DatumImplFromJson(Map<String, dynamic> json) => _$DatumImpl(
      nomorProyek: json['nomor_proyek'] as String?,
      namaProyek: json['nama_proyek'] as String?,
      alamat: json['alamat'] as String?,
      totalParkInvoice: json['total_park_invoice'],
      totalPostInvoice: json['total_post_invoice'],
    );

Map<String, dynamic> _$$DatumImplToJson(_$DatumImpl instance) =>
    <String, dynamic>{
      'nomor_proyek': instance.nomorProyek,
      'nama_proyek': instance.namaProyek,
      'alamat': instance.alamat,
      'total_park_invoice': instance.totalParkInvoice,
      'total_post_invoice': instance.totalPostInvoice,
    };
