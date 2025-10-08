import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/document_preview/domain/models/document_verification_model.dart';
import 'package:hk_circle/modules/document_preview/view/bloc/document_preview_bloc.dart';
import 'package:hk_circle/modules/document_preview/view/bloc/document_preview_event.dart';
import 'package:hk_circle/modules/document_preview/view/bloc/document_preview_state.dart';
import 'package:hk_circle/modules/document_preview/view/components/document_header.dart';
import 'package:hk_circle/modules/document_preview/view/components/document_viewer.dart';
import 'package:hk_circle/modules/invoice_detail/view/bloc/invoice_detail_bloc.dart';

@RoutePage()
class DocumentPreviewPage extends StatefulWidget {
  final String documentId;
  final String documentTitle;
  final String url;
  final String status;
  final String verifiedBy;
  final String verifiedAt;
  final int? invoiceId;
  final String type;

  const DocumentPreviewPage({
    super.key,
    required this.documentId,
    required this.documentTitle,
    required this.url,
    required this.status,
    required this.verifiedBy,
    required this.verifiedAt,
    this.invoiceId,
    required this.type,
  });

  @override
  State<DocumentPreviewPage> createState() => _DocumentPreviewPageState();
}

class _DocumentPreviewPageState extends State<DocumentPreviewPage>
    with DiCore, DiMixin {
  late DocumentPreviewBloc _bloc;
  DocumentVerificationModel? _currentDocument;

  @override
  void initState() {
    super.initState();
    _bloc = documentPreviewBloc;

    final initialStatus = _parseStatusFromString(widget.status);
    _currentDocument = DocumentVerificationModel(
      documentId: widget.documentId,
      documentTitle: widget.documentTitle,
      status: initialStatus,
      verifiedBy: widget.verifiedBy.isNotEmpty ? widget.verifiedBy : null,
      verifiedAt: widget.verifiedAt.isNotEmpty ? widget.verifiedAt : null,
    );

    _bloc.add(LoadDocumentStatus(
      documentId: widget.documentId,
      documentTitle: widget.documentTitle,
    ));
  }

  DocumentVerificationStatus _parseStatusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'valid':
      case 'verified':
      case '1':
        return DocumentVerificationStatus.valid;
      case 'invalid':
      case 'rejected':
      case '2':
        return DocumentVerificationStatus.invalid;
      default:
        return DocumentVerificationStatus.pending;
    }
  }

  String _buildVerificationInfo() {
    if (_currentDocument != null && _currentDocument!.hasStatus) {
      final verifiedBy = _currentDocument!.verifiedBy ?? 'Unknown';
      final verifiedAt = _currentDocument!.verifiedAt ?? 'Unknown time';
      final statusText = _currentDocument!.isValid ? 'valid' : 'tidak valid';
      return 'Terakhir ditandai $statusText oleh $verifiedBy, pada $verifiedAt';
    } else {
      // Fallback to original widget data if no current document status
      if (widget.verifiedBy.isNotEmpty && widget.verifiedAt.isNotEmpty) {
        return 'Terakhir ditandai oleh ${widget.verifiedBy}, pada ${widget.verifiedAt}';
      } else {
        return 'Belum ada verifikasi';
      }
    }
  }

  Widget _buildVerificationActions(DocumentPreviewState state) {
    final document = _currentDocument;
    final isLoading = state is DocumentVerificationLoading;

    if (document == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.only(
          right: context.rsP(mobile: 16),
          left: context.rsP(mobile: 16),
          top: context.rsP(mobile: 16),
          bottom: context.rsP(mobile: 4)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.gray300.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (document.hasStatus) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: EdgeInsets.all(context.rsP(mobile: 16)),
                      decoration: BoxDecoration(
                        color: document.isValid
                            ? AppColors.success100.withOpacity(0.3)
                            : AppColors.error100.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: document.isValid
                              ? AppColors.success300.withOpacity(0.5)
                              : AppColors.error300.withOpacity(0.5),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(context.rsP(mobile: 8)),
                            decoration: BoxDecoration(
                              color: document.isValid
                                  ? AppColors.success
                                  : AppColors.error,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              document.isValid
                                  ? Icons.check_circle_outline
                                  : Icons.cancel_outlined,
                              color: Colors.white,
                              size: context.rsF(mobile: 20),
                            ),
                          ),
                          SizedBox(width: context.rsP(mobile: 12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  document.isValid
                                      ? 'Dokumen ditandai valid'
                                      : 'Dokumen ditandai tidak valid',
                                  style: AppTextStyles.subtitle.copyWith(
                                    color: document.isValid
                                        ? AppColors.success700
                                        : AppColors.error700,
                                    fontWeight: FontWeight.w700,
                                    fontSize: context.rsF(mobile: 14),
                                  ),
                                ),
                                SizedBox(height: context.rsP(mobile: 2)),
                                Text(
                                  document.isValid
                                      ? 'Dokumen telah ditandai valid'
                                      : 'Dokumen telah ditandai tidak valid',
                                  style: AppTextStyles.small.copyWith(
                                    color: document.isValid
                                        ? AppColors.success600
                                        : AppColors.error600,
                                    fontSize: context.rsF(mobile: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: context.rsP(mobile: 12)),
                  // Button - flex 1 (show opposite action)
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : document.isValid
                              ? () => _handleReject()
                              : () => _handleApprove(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: document.isValid
                            ? AppColors.error
                            : AppColors.success,
                        foregroundColor: AppColors.onPrimary,
                        disabledBackgroundColor: AppColors.gray300,
                        disabledForegroundColor: AppColors.gray500,
                        padding: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 16),
                          horizontal: context.rsP(mobile: 8),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        shadowColor: (document.isValid
                                ? AppColors.error
                                : AppColors.success)
                            .withOpacity(0.3),
                      ).copyWith(
                        backgroundColor:
                            WidgetStateProperty.resolveWith<Color>((states) {
                          if (states.contains(WidgetState.disabled)) {
                            return AppColors.gray300;
                          }
                          if (document.isValid) {
                            // Reject button colors
                            if (states.contains(WidgetState.pressed)) {
                              return AppColors.error700;
                            }
                            if (states.contains(WidgetState.hovered)) {
                              return AppColors.error600;
                            }
                            return AppColors.error;
                          } else {
                            // Approve button colors
                            if (states.contains(WidgetState.pressed)) {
                              return AppColors.success700;
                            }
                            if (states.contains(WidgetState.hovered)) {
                              return AppColors.success600;
                            }
                            return AppColors.success;
                          }
                        }),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isLoading) ...[
                            SizedBox(
                              width: context.rsF(mobile: 18),
                              height: context.rsF(mobile: 18),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.onPrimary,
                                ),
                              ),
                            ),
                          ] else ...[
                            Icon(
                              document.isValid
                                  ? Icons.close_rounded
                                  : Icons.check_rounded,
                              size: context.rsF(mobile: 20),
                            ),
                            SizedBox(height: context.rsP(mobile: 4)),
                            Text(
                              document.isValid ? 'Tidak Valid' : 'Valid',
                              style: AppTextStyles.button.copyWith(
                                color: AppColors.onPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: context.rsF(mobile: 12),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ] else ...[
              // Original two-button layout when no status
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : () => _handleReject(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: AppColors.onPrimary,
                        disabledBackgroundColor: AppColors.gray300,
                        disabledForegroundColor: AppColors.gray500,
                        padding: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 16),
                          horizontal: context.rsP(mobile: 12),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        shadowColor: AppColors.error.withOpacity(0.3),
                      ).copyWith(
                        backgroundColor:
                            WidgetStateProperty.resolveWith<Color>((states) {
                          if (states.contains(WidgetState.disabled)) {
                            return AppColors.gray300;
                          }
                          if (states.contains(WidgetState.pressed)) {
                            return AppColors.error700;
                          }
                          if (states.contains(WidgetState.hovered)) {
                            return AppColors.error600;
                          }
                          return AppColors.error;
                        }),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isLoading) ...[
                            SizedBox(
                              width: context.rsF(mobile: 18),
                              height: context.rsF(mobile: 18),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.onPrimary,
                                ),
                              ),
                            ),
                            SizedBox(width: context.rsP(mobile: 8)),
                          ] else ...[
                            Icon(
                              Icons.close_rounded,
                              size: context.rsF(mobile: 20),
                            ),
                            SizedBox(width: context.rsP(mobile: 8)),
                          ],
                          Text(
                            'Tidak Valid',
                            style: AppTextStyles.button.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: context.rsF(mobile: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: context.rsP(mobile: 12)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isLoading ? null : () => _handleApprove(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        foregroundColor: AppColors.onPrimary,
                        disabledBackgroundColor: AppColors.gray300,
                        disabledForegroundColor: AppColors.gray500,
                        padding: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 16),
                          horizontal: context.rsP(mobile: 12),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        shadowColor: AppColors.success.withOpacity(0.3),
                      ).copyWith(
                        backgroundColor:
                            WidgetStateProperty.resolveWith<Color>((states) {
                          if (states.contains(WidgetState.disabled)) {
                            return AppColors.gray300;
                          }
                          if (states.contains(WidgetState.pressed)) {
                            return AppColors.success700;
                          }
                          if (states.contains(WidgetState.hovered)) {
                            return AppColors.success600;
                          }
                          return AppColors.success;
                        }),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isLoading) ...[
                            SizedBox(
                              width: context.rsF(mobile: 18),
                              height: context.rsF(mobile: 18),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.onPrimary,
                                ),
                              ),
                            ),
                            SizedBox(width: context.rsP(mobile: 8)),
                          ] else ...[
                            Icon(
                              Icons.check_rounded,
                              size: context.rsF(mobile: 20),
                            ),
                            SizedBox(width: context.rsP(mobile: 8)),
                          ],
                          Text(
                            'Valid',
                            style: AppTextStyles.button.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: context.rsF(mobile: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => routerService.pop(),
        ),
        centerTitle: false,
        title: Text(
          'Preview Dokumen',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: EdgeInsets.all(context.rsP(mobile: 8)),
              decoration: BoxDecoration(
                color: AppColors.textSecondary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.help_outline,
                color: AppColors.onPrimary,
                size: context.rsF(mobile: 20),
              ),
            ),
            onPressed: () {
              _showHelpDialog();
            },
          ),
          16.hGap,
        ],
      ),
      body: BlocConsumer<DocumentPreviewBloc, DocumentPreviewState>(
        bloc: _bloc,
        listener: (context, state) {
          if (state is DocumentVerificationSuccess) {
            invoiceDetailBloc.add(InvoiceDetailInitialized(
              projectId: widget.invoiceId.toString(),
              type: widget.type,
            ));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: state.updatedDocument.isValid
                    ? AppColors.success
                    : AppColors.error,
              ),
            );
            setState(() {
              _currentDocument = state.updatedDocument;
            });
          } else if (state is DocumentPreviewError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              DocumentHeader(
                title: widget.documentTitle,
                verifiedBy: _currentDocument?.verifiedBy ?? widget.verifiedBy,
                verificationInfo: _buildVerificationInfo(),
              ),
              Expanded(
                child: DocumentViewer(
                  documentUrl: widget.url,
                ),
              ),
              _buildVerificationActions(state),
            ],
          );
        },
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Bantuan',
          style: AppTextStyles.subtitle.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Halaman ini menampilkan preview dokumen yang perlu ditandai. Anda dapat melihat detail dokumen dan memilih untuk menyetujui atau menolak dokumen tersebut.',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Mengerti',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleReject() {
    if (widget.invoiceId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Missing invoice ID or nama. Cannot process rejection.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Konfirmasi Dokumen',
          style: AppTextStyles.subtitle.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Apakah Anda yakin ingin menolak dokumen ini?',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Batal',
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _bloc.add(RejectDocument(
                invoiceId: widget.invoiceId!,
                nama: widget.documentTitle,
              ));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.onPrimary,
            ),
            child: Text(
              'Tidak Valid',
            ),
          ),
        ],
      ),
    );
  }

  void _handleApprove() {
    if (widget.invoiceId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Missing invoice ID or nama. Cannot process approval.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Konfirmasi Dokumen',
          style: AppTextStyles.subtitle.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Apakah Anda yakin ingin menyetujui dokumen ini?',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Batal',
              style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _bloc.add(VerifyDocument(
                invoiceId: widget.invoiceId!,
                nama: widget.documentTitle,
                status: DocumentVerificationStatus.valid,
              ));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.success,
              foregroundColor: AppColors.onPrimary,
            ),
            child: const Text('Valid'),
          ),
        ],
      ),
    );
  }
}
