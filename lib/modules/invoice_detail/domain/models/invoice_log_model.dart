import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_log_response.dart';

class InvoiceLogModel {
  final String lastUpdatedAt;
  final List<InvoiceLogItemModel> data;
  final bool success;

  const InvoiceLogModel({
    required this.lastUpdatedAt,
    required this.data,
    required this.success,
  });

  factory InvoiceLogModel.fromEntity(InvoiceLogResponse entity) {
    return InvoiceLogModel(
      lastUpdatedAt: entity.lastUpdatedAt ?? '',
      data: (entity.data ?? [])
          .map((item) => InvoiceLogItemModel.fromEntity(item))
          .toList(),
      success: entity.success ?? false,
    );
  }
}

class InvoiceLogItemModel {
  final int id;
  final String message;
  final String messageTgl;
  final String messageBy;
  final String nama;
  final String tipeSubModul;
  final int status;
  final String tipeActivity;
  final String tanggal;
  final String statusTipeActivity;

  const InvoiceLogItemModel({
    required this.id,
    required this.message,
    required this.messageTgl,
    required this.messageBy,
    required this.nama,
    required this.tipeSubModul,
    required this.status,
    required this.tipeActivity,
    required this.tanggal,
    required this.statusTipeActivity,
  });

  factory InvoiceLogItemModel.fromEntity(InvoiceLogItemEntity entity) {
    return InvoiceLogItemModel(
      id: entity.id ?? 0,
      message: entity.message ?? '',
      messageTgl: entity.messageTgl ?? '',
      messageBy: entity.messageBy ?? '',
      nama: entity.nama ?? '',
      tipeSubModul: entity.tipeSubModul ?? '',
      status: entity.status ?? 0,
      tipeActivity: entity.tipeActivity ?? '',
      tanggal: entity.tanggal ?? '',
      statusTipeActivity: entity.statusTipeActivity ?? '',
    );
  }
}
