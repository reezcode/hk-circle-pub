import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:remixicon/remixicon.dart';

class DocumentSummaryWidget extends StatelessWidget {
  final int belumDitandai;
  final int valid;
  final int tidakValid;
  final String? title;

  const DocumentSummaryWidget({
    super.key,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    this.title,
  });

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
          Text(
            title ?? 'RINGKASAN HASIL CEK DOKUMEN',
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          16.vGap,
          Row(
            children: [
              Expanded(
                child: _buildCheckItem(
                  count: belumDitandai,
                  label: 'Belum Ditandai',
                  color: AppColors.disabled,
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.disabled.withValues(alpha: 0.3),
              ),
              Expanded(
                child: _buildCheckItem(
                    count: valid,
                    label: 'Valid',
                    color: AppColors.success,
                    labelColor: AppColors.success,
                    prefixIcon: Icon(Remix.checkbox_circle_fill,
                        color: AppColors.success, size: 16)),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColors.disabled.withValues(alpha: 0.3),
              ),
              Expanded(
                child: _buildCheckItem(
                    count: tidakValid,
                    label: 'Tidak Valid',
                    color: AppColors.error,
                    prefixIcon: Icon(Remix.close_circle_fill,
                        color: AppColors.error, size: 16),
                    labelColor: AppColors.error),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem({
    required int count,
    required String label,
    required Color color,
    Color? labelColor,
    Icon? prefixIcon,
  }) {
    return Builder(builder: (context) {
      return Column(
        children: [
          Text(
            count.toString(),
            style: AppTextStyles.title.copyWith(
              fontSize: context.rsF(mobile: 28),
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          4.vGap,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (prefixIcon != null) ...[
                prefixIcon,
                4.hGap,
              ],
              Text(
                label,
                style: AppTextStyles.small
                    .copyWith(color: labelColor ?? AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      );
    });
  }
}
