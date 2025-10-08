import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:remixicon/remixicon.dart';

class DocumentViewer extends StatefulWidget {
  final String documentUrl;

  const DocumentViewer({
    super.key,
    required this.documentUrl,
  });

  @override
  State<DocumentViewer> createState() => _DocumentViewerState();
}

class _DocumentViewerState extends State<DocumentViewer> {
  bool isFullscreen = false;
  PDFViewController? _pdfViewController;
  bool showPdf = false;
  bool isDownloading = false;
  bool isDownloaded = false;
  String? localPdfPath;
  String? downloadError;
  double downloadProgress = 0.0;
  int totalPages = 0;
  int currentPage = 0;
  bool isReady = false;

  bool isValidating = false;
  bool? isValidPdf;
  String? validationError;

  @override
  void initState() {
    super.initState();
    // log('Initializing PDF viewer with URL: ${widget.documentUrl}');
    _downloadPdf();
  }

  @override
  void dispose() {
    _cleanupDownloadedFile();
    super.dispose();
  }

  Future<void> _cleanupDownloadedFile() async {
    if (localPdfPath != null) {
      try {
        final file = File(localPdfPath!);
        if (await file.exists()) {
          await file.delete();
        }
      } catch (e) {
        log('Error cleaning up downloaded file: $e');
      }
    }
  }

  Future<bool> _validatePdfFile(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) {
        return false;
      }

      final fileSize = await file.length();
      if (fileSize == 0) {
        return false;
      }

      final bytes = await file.readAsBytes();
      if (bytes.length < 4) {
        return false;
      }

      final header = String.fromCharCodes(bytes.take(4));
      if (!header.startsWith('%PDF')) {
        return false;
      }

      return true;
    } catch (e) {
      log('Error validating PDF file: $e');
      return false;
    }
  }

  Future<void> _validateAndSetState() async {
    if (localPdfPath == null || isValidating) return;

    setState(() {
      isValidating = true;
      isValidPdf = null;
      validationError = null;
    });

    try {
      final isValid = await _validatePdfFile(localPdfPath!);
      if (mounted) {
        setState(() {
          isValidating = false;
          isValidPdf = isValid;
          if (!isValid) {
            validationError = 'The downloaded file is not a valid PDF';
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isValidating = false;
          isValidPdf = false;
          validationError = 'Error validating PDF: $e';
        });
      }
    }
  }

  Future<void> _downloadPdf() async {
    final pdfUrl = widget.documentUrl;

    setState(() {
      isDownloading = true;
      downloadError = null;
      downloadProgress = 0.0;
      isValidating = false;
      isValidPdf = null;
      validationError = null;
    });

    try {
      await _cleanupDownloadedFile();

      // log('Starting PDF download from: $pdfUrl');

      final response = await http.get(
        Uri.parse(pdfUrl),
        headers: {
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          'Accept': 'application/pdf,*/*',
        },
      );

      log('Download response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            'document_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final file = File('${directory.path}/$fileName');

        await file.parent.create(recursive: true);

        await file.writeAsBytes(response.bodyBytes, flush: true);

        if (!await file.exists()) {
          throw Exception('Failed to save PDF file');
        }

        final fileSize = await file.length();
        if (fileSize == 0) {
          throw Exception('PDF file is empty');
        }

        // log('PDF downloaded successfully (${(fileSize / 1024).toStringAsFixed(1)} KB)');

        setState(() {
          isDownloading = false;
          isDownloaded = true;
          localPdfPath = file.path;
          downloadProgress = 1.0;
          showPdf = true;
        });

        _validateAndSetState();
      } else {
        throw Exception(
            'Failed to download PDF: ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e) {
      // log('PDF download error: $e');
      setState(() {
        isDownloading = false;
        downloadError = e.toString();
        localPdfPath = null;
        isDownloaded = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(context.rsP(mobile: 20)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.gray200,
          width: context.rsW(mobile: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gray300.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(context.rsP(mobile: 12)),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppColors.gray200,
                  width: context.rsW(mobile: 1),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (totalPages > 0 && isReady)
                  Text(
                    'Page ${currentPage + 1} of $totalPages',
                    style: AppTextStyles.small.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                else
                  const SizedBox(),
                Row(
                  children: [
                    if (totalPages > 1 && isReady) ...[
                      GestureDetector(
                        onTap: currentPage > 0
                            ? () {
                                _pdfViewController?.setPage(currentPage - 1);
                              }
                            : null,
                        child: Container(
                          padding: EdgeInsets.all(context.rsP(mobile: 6)),
                          decoration: BoxDecoration(
                            color: currentPage > 0
                                ? AppColors.gray100
                                : AppColors.gray100.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            Remix.arrow_left_s_line,
                            color: currentPage > 0
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                            size: context.rsF(mobile: 16),
                          ),
                        ),
                      ),
                      8.hGap,
                      GestureDetector(
                        onTap: currentPage < totalPages - 1
                            ? () {
                                _pdfViewController?.setPage(currentPage + 1);
                              }
                            : null,
                        child: Container(
                          padding: EdgeInsets.all(context.rsP(mobile: 6)),
                          decoration: BoxDecoration(
                            color: currentPage < totalPages - 1
                                ? AppColors.gray100
                                : AppColors.gray100.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            Remix.arrow_right_s_line,
                            color: currentPage < totalPages - 1
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                            size: context.rsF(mobile: 16),
                          ),
                        ),
                      ),
                      12.hGap,
                    ],
                    if (showPdf && isValidPdf == true)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isFullscreen = !isFullscreen;
                          });
                          _showFullscreenDialog();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.rsP(mobile: 12),
                            vertical: context.rsP(mobile: 6),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Remix.fullscreen_line,
                                color: AppColors.onPrimary,
                                size: context.rsF(mobile: 16),
                              ),
                              6.hGap,
                              Text(
                                'Fullscreen',
                                style: AppTextStyles.small.copyWith(
                                  color: AppColors.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(context.rsP(mobile: 20)),
              child: _buildDocumentContent(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentContent(BuildContext context) {
    if (isDownloading) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                value: downloadProgress > 0 ? downloadProgress : null,
                color: AppColors.primary,
                strokeWidth: 3,
              ),
              24.vGap,
              Text(
                'Downloading PDF...',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              8.vGap,
              Text(
                '${(downloadProgress * 100).toStringAsFixed(0)}%',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (downloadError != null) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Remix.file_warning_line,
                size: context.rsF(mobile: 48),
                color: AppColors.error,
              ),
              16.vGap,
              Text(
                'Download Failed',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              8.vGap,
              Text(
                downloadError!,
                style: AppTextStyles.small.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              24.vGap,
              ElevatedButton(
                onPressed: _downloadPdf,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: EdgeInsets.symmetric(
                    horizontal: context.rsP(mobile: 16),
                    vertical: context.rsP(mobile: 8),
                  ),
                ),
                child: Text(
                  'Retry',
                  style: AppTextStyles.small.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (localPdfPath != null) {
      return _buildPdfViewerContent(context);
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.gray100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.gray200,
          width: context.rsW(mobile: 1),
        ),
      ),
      child: Center(
        child: Text(
          'PDF not available',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildPdfViewerContent(BuildContext context) {
    if (isValidPdf == null && !isValidating) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _validateAndSetState();
      });
    }

    if (isValidating) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: context.rsW(mobile: 2),
              ),
              16.vGap,
              Text(
                'Validating PDF...',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (isValidPdf == false) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Remix.file_warning_line,
                size: context.rsF(mobile: 48),
                color: AppColors.error,
              ),
              16.vGap,
              Text(
                'Invalid PDF File',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              8.vGap,
              Text(
                validationError ?? 'The downloaded file is not a valid PDF',
                style: AppTextStyles.small.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              24.vGap,
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showPdf = false;
                    isDownloaded = false;
                    localPdfPath = null;
                    isValidPdf = null;
                    isValidating = false;
                    validationError = null;
                  });
                  _downloadPdf();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                ),
                child: Text('Re-download'),
              ),
            ],
          ),
        ),
      );
    }

    if (isValidPdf == true) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.gray200,
              width: context.rsW(mobile: 1),
            ),
          ),
          child: PDFView(
            filePath: localPdfPath!,
            swipeHorizontal: false,
            autoSpacing: true,
            pageFling: true,
            pageSnap: true,
            defaultPage: currentPage,
            fitPolicy: FitPolicy.WIDTH,
            preventLinkNavigation: false,
            backgroundColor: Colors.white,
            onRender: (pages) {
              log('PDF rendered with $pages pages');
              setState(() {
                totalPages = pages!;
                isReady = true;
              });
            },
            onError: (error) {
              log('PDF Error: $error');
              if (mounted) {
                setState(() {
                  showPdf = false;
                  isDownloaded = false;
                  localPdfPath = null;
                  downloadError = 'PDF file is corrupted or invalid: $error';
                  isValidPdf = null;
                  isValidating = false;
                  validationError = null;
                });
              }
            },
            onPageError: (page, error) {
              // log('PDF Page Error: page $page, error: $error');
            },
            onViewCreated: (PDFViewController pdfViewController) {
              // log('PDF View created successfully');
              _pdfViewController = pdfViewController;
            },
            onLinkHandler: (uri) {
              // log('PDF Link clicked: $uri');
            },
            onPageChanged: (int? page, int? total) {
              // log('PDF Page changed: $page of $total');
              setState(() {
                currentPage = page ?? 0;
                if (total != null) totalPages = total;
              });
            },
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.gray100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.gray200,
          width: context.rsW(mobile: 1),
        ),
      ),
      child: Center(
        child: Text(
          'PDF not available',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  void _showFullscreenDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.surface,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.close, color: AppColors.textPrimary),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              'Preview Dokumen - Fullscreen',
              style: AppTextStyles.subtitle.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              if (totalPages > 0 && isReady)
                Padding(
                  padding: EdgeInsets.only(right: context.rsP(mobile: 16)),
                  child: Center(
                    child: Text(
                      'Page ${currentPage + 1} of $totalPages',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: Container(
            color: Colors.white,
            child: PDFView(
              filePath: localPdfPath!,
              swipeHorizontal: false,
              autoSpacing: true,
              pageFling: true,
              pageSnap: true,
              defaultPage: currentPage,
              fitPolicy: FitPolicy.WIDTH,
              preventLinkNavigation: false,
              backgroundColor: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
