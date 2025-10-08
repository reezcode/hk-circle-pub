import 'package:equatable/equatable.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';

abstract class DocumentPreviewState extends Equatable {
  const DocumentPreviewState();

  @override
  List<Object?> get props => [];
}

class DocumentPreviewInitial extends DocumentPreviewState {}

class DocumentPreviewLoading extends DocumentPreviewState {}

class DocumentPreviewLoaded extends DocumentPreviewState {
  final DocumentVerificationModel document;

  const DocumentPreviewLoaded({required this.document});

  @override
  List<Object?> get props => [document];
}

class DocumentVerificationLoading extends DocumentPreviewState {}

class DocumentVerificationSuccess extends DocumentPreviewState {
  final String message;
  final DocumentVerificationModel updatedDocument;

  const DocumentVerificationSuccess({
    required this.message,
    required this.updatedDocument,
  });

  @override
  List<Object?> get props => [message, updatedDocument];
}

class DocumentPreviewError extends DocumentPreviewState {
  final String message;

  const DocumentPreviewError({required this.message});

  @override
  List<Object?> get props => [message];
}
