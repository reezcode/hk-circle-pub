import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/dashboard/view/components/main_tabs.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_status_enum.dart';
import 'package:hk_circle/modules/invoice_detail/view/components/verification_status_content.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';

class DocumentListSection extends StatefulWidget {
  final List<DocumentUiModel> documents;
  final List<VerificationStepUiModel> verificationSteps;
  final String projectId;
  final String type;

  const DocumentListSection({
    super.key,
    required this.documents,
    required this.projectId,
    required this.verificationSteps,
    required this.type,
  });

  @override
  State<DocumentListSection> createState() => _DocumentListSectionState();
}

class _DocumentListSectionState extends State<DocumentListSection>
    with DiCore, DiMixin {
  int selectedIndex = 0;
  final List<String> tabs = ['Dokumen', 'Status Verifikasi'];
  final TextEditingController _searchController = TextEditingController();
  List<DocumentUiModel> _filteredDocuments = [];

  @override
  void initState() {
    super.initState();
    _filteredDocuments = widget.documents;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredDocuments = widget.documents;
      } else {
        _filteredDocuments = widget.documents.where((document) {
          return document.name.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MainTabs(
              selectedIndex: selectedIndex,
              tabs: tabs,
              onTabChanged: (idx) {
                setState(() {
                  selectedIndex = idx;
                });
              }),
          16.vGap,
          if (selectedIndex == 0) ...[
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: context.rsP(mobile: 16),
                  vertical: context.rsP(mobile: 8)),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.disabled.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari dokumen',
                        hintStyle: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                      },
                      child: Icon(
                        Icons.clear,
                        color: AppColors.textSecondary,
                        size: context.rsF(mobile: 20),
                      ),
                    )
                  else
                    Icon(
                      Icons.search,
                      color: AppColors.error,
                      size: context.rsF(mobile: 24),
                    ),
                  8.hGap,
                  Icon(
                    Icons.tune,
                    color: AppColors.error,
                    size: context.rsF(mobile: 24),
                  ),
                ],
              ),
            ),
            20.vGap,
            _filteredDocuments.isEmpty && _searchController.text.isNotEmpty
                ? _buildEmptySearchState()
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _filteredDocuments.length,
                    separatorBuilder: (context, index) => 16.vGap,
                    itemBuilder: (context, index) {
                      final document = _filteredDocuments[index];
                      return _buildDocumentCard(document);
                    },
                  ),
          ] else ...[
            VerificationStatusContent(
              verificationSteps: widget.verificationSteps,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptySearchState() {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 32)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: context.rsF(mobile: 48),
            color: AppColors.disabled,
          ),
          16.vGap,
          Text(
            'Tidak ada dokumen ditemukan',
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          8.vGap,
          Text(
            'Coba kata kunci lain untuk menemukan dokumen',
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentCard(DocumentUiModel document) {
    return Builder(builder: (context) {
      return Container(
        padding: EdgeInsets.all(context.rsP(mobile: 16)),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: document.status == DocumentStatus.invalid
                ? AppColors.error.withValues(alpha: 0.5)
                : document.status == DocumentStatus.valid
                    ? AppColors.success.withValues(alpha: 0.5)
                    : AppColors.disabled.withValues(alpha: 0.3),
            width: document.status == DocumentStatus.invalid ||
                    document.status == DocumentStatus.valid
                ? 2
                : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(context.rsP(mobile: 8)),
                  decoration: BoxDecoration(
                    color: _getStatusColor(
                      document.status,
                    ).withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getStatusIcon(document.status),
                    color: _getStatusColor(document.status),
                    size: context.rsF(mobile: 16),
                  ),
                ),
                12.hGap,
                Expanded(
                  child: Text(
                    document.name,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                // if (document.status == DocumentStatus.notMarked)
                TextButton(
                  onPressed: () {
                    routerService.push(DocumentPreviewRoute(
                        documentId: '',
                        status: document.status.name,
                        invoiceId: int.parse(widget.projectId),
                        verifiedBy: document.markedBy ?? '-',
                        verifiedAt: document.markedAt ?? '-',
                        url: document.url,
                        type: widget.type,
                        documentTitle: document.name));
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Lihat',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      4.hGap,
                      Icon(
                        Icons.arrow_forward,
                        color: AppColors.primary,
                        size: context.rsF(mobile: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            8.vGap,
            if (document.status == DocumentStatus.notMarked) ...[
              Text(
                'Dokumen belum ditandai',
                style: AppTextStyles.small.copyWith(
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            if (document.status == DocumentStatus.valid) ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(context.rsP(mobile: 12)),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ditandai valid oleh: ${document.markedBy}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    4.vGap,
                    Text(
                      'Pada: ${document.markedAt}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            // if(do)
            if (document.status == DocumentStatus.invalid &&
                document.markedBy != null &&
                document.markedAt != null) ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(context.rsP(mobile: 12)),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.error.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ditandai tidak valid oleh: ${document.markedBy}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    4.vGap,
                    Text(
                      'Pada: ${document.markedAt}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    // 8.vGap,
                    // TextButton(
                    //   onPressed: () {
                    //     // Show detailed rejection reason
                    //   },
                    //   style: TextButton.styleFrom(
                    //     padding: EdgeInsets.zero,
                    //     minimumSize: Size.zero,
                    //     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    //   ),
                    //   child: Row(
                    //     mainAxisSize: MainAxisSize.min,
                    //     children: [
                    //       Text(
                    //         'Lihat',
                    //         style: AppTextStyles.small.copyWith(
                    //           color: AppColors.primary,
                    //           fontWeight: FontWeight.w600,
                    //         ),
                    //       ),
                    //       4.hGap,
                    //       Icon(
                    //         Icons.arrow_forward,
                    //         color: AppColors.primary,
                    //         size: context.rsF(mobile: 12),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ],
        ),
      );
    });
  }

  Color _getStatusColor(DocumentStatus status) {
    switch (status) {
      case DocumentStatus.notMarked:
        return AppColors.disabled;
      case DocumentStatus.valid:
        return AppColors.success;
      case DocumentStatus.invalid:
        return AppColors.error;
    }
  }

  IconData _getStatusIcon(DocumentStatus status) {
    switch (status) {
      case DocumentStatus.notMarked:
        return Icons.radio_button_unchecked;
      case DocumentStatus.valid:
        return Icons.check_circle;
      case DocumentStatus.invalid:
        return Icons.cancel;
    }
  }
}
