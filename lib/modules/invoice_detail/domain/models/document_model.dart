import 'dart:math';

import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_document_response.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_status_enum.dart';

class DocumentModel {
  final String id;
  final String title;
  final String description;
  final DocumentStatus status;
  final String? markedBy;
  final DateTime? markedAt;
  final String url;

  const DocumentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.url,
    this.markedBy,
    this.markedAt,
  });

  factory DocumentModel.fromEntity(DocumentResponse entity) {
    return DocumentModel(
      id: Random().nextInt(100000).toString(),
      title: entity.nama ?? '',
      description: '',
      status: _mapStringToDocumentStatus(entity.statusValid == 1
          ? 'valid'
          : entity.statusValid == 2 && entity.markedByName != null
              ? 'tidakValid'
              : 'belumDitandai'),
      url: entity.file?.url ?? '',
      markedBy: entity.markedByName,
      markedAt: entity.markedAt != null
          ? DateTime.parse(entity.markedAt.toString())
          : null,
    );
  }

  static DocumentStatus _mapStringToDocumentStatus(String status) {
    switch (status) {
      case 'valid':
        return DocumentStatus.valid;
      case 'tidakValid':
        return DocumentStatus.invalid;
      case 'belumDitandai':
      default:
        return DocumentStatus.notMarked;
    }
  }
}
