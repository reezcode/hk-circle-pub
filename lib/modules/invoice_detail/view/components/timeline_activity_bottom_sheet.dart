import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/invoice_log_ui_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TimelineActivityBottomSheet extends StatelessWidget {
  final InvoiceLogUiModel? logData;
  final bool isLoading;

  const TimelineActivityBottomSheet({
    super.key,
    this.logData,
    this.isLoading = false,
  });

  static void show(
    BuildContext context, {
    InvoiceLogUiModel? logData,
    bool isLoading = false,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TimelineActivityBottomSheet(
        logData: logData,
        isLoading: isLoading,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: context.rsW(mobile: 40),
            height: context.rsH(mobile: 4),
            margin: EdgeInsets.only(top: context.rsP(mobile: 12)),
            decoration: BoxDecoration(
              color: AppColors.disabled,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.all(context.rsP(mobile: 16)),
            child: Row(
              children: [
                const Spacer(),
                Text(
                  'TIMELINE ACTIVITY',
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: context.rsF(mobile: 14),
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),

          24.vGap,

          // Timeline content
          Expanded(
            child: Skeletonizer(
              enabled: isLoading,
              child: SingleChildScrollView(
                padding:
                    EdgeInsets.symmetric(horizontal: context.rsP(mobile: 16)),
                child: _buildTimelineContent(),
              ),
            ),
          ),

          // Close button
          Padding(
            padding: EdgeInsets.all(context.rsP(mobile: 16)),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: AppColors.onPrimary,
                  padding:
                      EdgeInsets.symmetric(vertical: context.rsP(mobile: 16)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Tutup',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(
    String label,
    Color color,
    bool isValid,
  ) {
    return Builder(builder: (context) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: context.rsW(mobile: 8),
            height: context.rsH(mobile: 8),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          8.hGap,
          Text(
            label,
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
              fontSize: context.rsF(mobile: 12),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildTimelineContent() {
    if (isLoading || logData == null) {
      return _buildSkeletonTimeline();
    }

    if (logData!.items.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: logData!.items.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final isLast = index == logData!.items.length - 1;

        return _buildTimelineItem(item, isLast);
      }).toList(),
    );
  }

  Widget _buildTimelineItem(InvoiceLogItemUiModel item, bool isLast) {
    return Builder(builder: (context) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline indicator
            Column(
              children: [
                Container(
                  width: context.rsW(mobile: 24),
                  height: context.rsH(mobile: 24),
                  decoration: BoxDecoration(
                    color: _getStatusColor(item.status),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.isCompleted ? Icons.check : Icons.circle,
                    color: AppColors.onPrimary,
                    size: context.rsF(mobile: 12),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: context.rsW(mobile: 2),
                      color: AppColors.disabled.withValues(alpha: 0.3),
                      margin: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 4)),
                    ),
                  ),
              ],
            ),

            16.hGap,

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.name,
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      8.hGap,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: context.rsP(mobile: 8),
                            vertical: context.rsP(mobile: 2)),
                        decoration: BoxDecoration(
                          color: _getStatusColor(item.status),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.status,
                          style: AppTextStyles.small.copyWith(
                            color: AppColors.onPrimary,
                            fontSize: context.rsF(mobile: 10),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  4.vGap,
                  Text(
                    item.date,
                    style: AppTextStyles.small.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: context.rsF(mobile: 12),
                    ),
                  ),
                  4.vGap,
                  Text(
                    item.action,
                    style: AppTextStyles.body.copyWith(
                      fontSize: context.rsF(mobile: 14),
                      color: AppColors.textPrimary,
                    ),
                  ),
                  4.vGap,
                  if (item.note.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(context.rsP(mobile: 12)),
                      decoration: BoxDecoration(
                        color: item.status.toLowerCase() == 'rejected'
                            ? AppColors.error.withValues(alpha: 0.1)
                            : AppColors.success.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.note,
                        style: AppTextStyles.body.copyWith(
                          fontSize: context.rsF(mobile: 14),
                          color: item.status.toLowerCase() == 'rejected'
                              ? AppColors.error
                              : AppColors.success,
                        ),
                      ),
                    ),
                  8.vGap,
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSkeletonTimeline() {
    return Builder(builder: (context) {
      return Column(
        children: List.generate(3, (index) {
          final isLast = index == 2;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: context.rsW(mobile: 24),
                    height: context.rsH(mobile: 24),
                    decoration: BoxDecoration(
                      color: AppColors.disabled,
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: context.rsW(mobile: 2),
                      height: context.rsH(mobile: 60),
                      color: AppColors.disabled.withValues(alpha: 0.3),
                      margin: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 4)),
                    ),
                ],
              ),
              16.hGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: context.rsH(mobile: 16),
                      color: AppColors.disabled,
                    ),
                    8.vGap,
                    Container(
                      width: context.rsW(mobile: 120),
                      height: context.rsH(mobile: 12),
                      color: AppColors.disabled,
                    ),
                    8.vGap,
                    Container(
                      width: context.rsW(mobile: 200),
                      height: context.rsH(mobile: 14),
                      color: AppColors.disabled,
                    ),
                    24.vGap,
                  ],
                ),
              ),
            ],
          );
        }),
      );
    });
  }

  Widget _buildEmptyState() {
    return Builder(builder: (context) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(context.rsP(mobile: 32)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.timeline,
                size: context.rsF(mobile: 64),
                color: AppColors.disabled,
              ),
              16.vGap,
              Text(
                'Belum ada aktivitas',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              8.vGap,
              Text(
                'Aktivitas timeline akan muncul di sini',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    });
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'verified':
      case 'completed':
      case 'approved':
        return AppColors.success;
      case 'rejected':
      case 'invalid':
        return AppColors.error;
      case 'belum ditandai':
      case 'pending':
      case 'waiting':
        return AppColors.disabled;
      default:
        return AppColors.disabled;
    }
  }
}
