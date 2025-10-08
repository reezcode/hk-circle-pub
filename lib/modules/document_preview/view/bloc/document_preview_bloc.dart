import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';
import 'package:hk_circle/modules/document_preview/view/bloc/document_preview_event.dart';
import 'package:hk_circle/modules/document_preview/view/bloc/document_preview_state.dart';

@Controller()
class DocumentPreviewBloc
    extends Bloc<DocumentPreviewEvent, DocumentPreviewState>
    with DiCore, DiMixin {
  DocumentPreviewBloc() : super(DocumentPreviewInitial()) {
    on<LoadDocumentStatus>(_onLoadDocumentStatus);
    on<VerifyDocument>(_onVerifyDocument);
    on<RejectDocument>(_onRejectDocument);
  }

  Future<void> _onLoadDocumentStatus(
    LoadDocumentStatus event,
    Emitter<DocumentPreviewState> emit,
  ) async {
    try {
      emit(DocumentPreviewLoading());

      final document = await getDocumentStatusUseCase(
        documentId: event.documentId,
        documentTitle: event.documentTitle,
      );

      emit(DocumentPreviewLoaded(document: document));
    } catch (e) {
      emit(DocumentPreviewError(message: e.toString()));
    }
  }

  Future<void> _onVerifyDocument(
    VerifyDocument event,
    Emitter<DocumentPreviewState> emit,
  ) async {
    try {
      emit(DocumentVerificationLoading());

      final success = await verifyDocumentUseCase(
        invoiceId: event.invoiceId,
        nama: event.nama,
        status: event.status,
      );

      if (success) {
        final currentState = state;
        final now = DateTime.now();
        final currentTime =
            '${now.day}/${now.month}/${now.year} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

        // Get current user name
        String currentUserName = 'Current User';
        try {
          final userProfile = await getUserProfileUseCase();
          currentUserName =
              userProfile.nama.isNotEmpty ? userProfile.nama : 'Current User';
        } catch (e) {
          // Fallback to default if user profile fetch fails
          currentUserName = 'Current User';
        }

        if (currentState is DocumentPreviewLoaded) {
          final updatedDocument = currentState.document.copyWith(
            status: event.status,
            verifiedBy: currentUserName,
            verifiedAt: currentTime,
            message: event.status == DocumentVerificationStatus.valid
                ? 'Document has been verified as valid'
                : 'Document has been marked as invalid',
          );

          emit(DocumentVerificationSuccess(
            message: event.status == DocumentVerificationStatus.valid
                ? 'Document verified successfully'
                : 'Document rejected successfully',
            updatedDocument: updatedDocument,
          ));
        } else {
          emit(DocumentVerificationSuccess(
            message: 'Document verification completed',
            updatedDocument: DocumentVerificationModel(
              documentId: event.invoiceId.toString(),
              documentTitle: event.nama,
              status: event.status,
              verifiedBy: currentUserName,
              verifiedAt: currentTime,
            ),
          ));
        }
      } else {
        emit(const DocumentPreviewError(message: 'Failed to verify document'));
      }
    } catch (e) {
      emit(DocumentPreviewError(message: 'Error: ${e.toString()}'));
    }
  }

  Future<void> _onRejectDocument(
    RejectDocument event,
    Emitter<DocumentPreviewState> emit,
  ) async {
    add(VerifyDocument(
      invoiceId: event.invoiceId,
      nama: event.nama,
      status: DocumentVerificationStatus.invalid,
    ));
  }
}
