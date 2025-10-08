// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_log_response.freezed.dart';
part 'invoice_log_response.g.dart';

@freezed
class InvoiceLogResponse with _$InvoiceLogResponse {
  const factory InvoiceLogResponse({
    @JsonKey(name: 'last_updated_at') String? lastUpdatedAt,
    @JsonKey(name: 'data') List<InvoiceLogItemEntity>? data,
    @JsonKey(name: 'success') bool? success,
  }) = _InvoiceLogResponse;

  factory InvoiceLogResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLogResponseFromJson(json);
}

@freezed
class InvoiceLogItemEntity with _$InvoiceLogItemEntity {
  const factory InvoiceLogItemEntity({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'message_tgl') String? messageTgl,
    @JsonKey(name: 'message_by') String? messageBy,
    @JsonKey(name: 'nama') String? nama,
    @JsonKey(name: 'tipe_sub_modul') String? tipeSubModul,
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'tipe_activity') String? tipeActivity,
    @JsonKey(name: 'tanggal') String? tanggal,
    @JsonKey(name: 'status_tipe_activity') String? statusTipeActivity,
  }) = _InvoiceLogItemEntity;

  factory InvoiceLogItemEntity.fromJson(Map<String, dynamic> json) =>
      _$InvoiceLogItemEntityFromJson(json);
}
