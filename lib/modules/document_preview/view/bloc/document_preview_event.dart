import 'package:equatable/equatable.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';

abstract class DocumentPreviewEvent extends Equatable {
  const DocumentPreviewEvent();

  @override
  List<Object?> get props => [];
}

class LoadDocumentStatus extends DocumentPreviewEvent {
  final String documentId;
  final String documentTitle;

  const LoadDocumentStatus({
    required this.documentId,
    required this.documentTitle,
  });

  @override
  List<Object?> get props => [documentId, documentTitle];
}

class VerifyDocument extends DocumentPreviewEvent {
  final int invoiceId;
  final String nama;
  final DocumentVerificationStatus status;

  const VerifyDocument({
    required this.invoiceId,
    required this.nama,
    required this.status,
  });

  @override
  List<Object?> get props => [invoiceId, nama, status];
}

class RejectDocument extends DocumentPreviewEvent {
  final int invoiceId;
  final String nama;

  const RejectDocument({
    required this.invoiceId,
    required this.nama,
  });

  @override
  List<Object?> get props => [invoiceId, nama];
}
