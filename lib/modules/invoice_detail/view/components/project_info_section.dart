import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';

class ProjectInfoSection extends StatelessWidget {
  final DetailUiModel projectDetail;

  const ProjectInfoSection({super.key, required this.projectDetail});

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
            projectDetail.projectName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.title.copyWith(
              fontSize: context.rsF(mobile: 16),
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          8.vGap,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: context.rsH(mobile: 16),
                  children: [
                    _buildInfoItem(
                      label: 'Divisi',
                      value: projectDetail.division,
                    ),
                    _buildInfoItem(
                      label: 'Nama Rekanan',
                      value: projectDetail.companyName,
                      valueStyle: AppTextStyles.body.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: context.rsF(mobile: 14),
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    _buildInfoItem(
                      label: 'Nilai (Rp.)',
                      value: projectDetail.amount,
                    ),
                  ],
                ),
              ),
              16.hGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: context.rsH(mobile: 16),
                  children: [
                    _buildInfoItem(
                      label: 'Jenis Kontrak',
                      value: projectDetail.contractType,
                    ),
                    _buildInfoItem(
                      label: 'Nomor BAP',
                      value: projectDetail.bapNumber,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    TextStyle? valueStyle,
  }) {
    return Builder(builder: (context) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.small.copyWith(color: AppColors.textSecondary),
          ),
          4.vGap,
          Text(
            value,
            style: valueStyle ??
                AppTextStyles.body.copyWith(
                  fontSize: context.rsF(mobile: 14),
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      );
    });
  }
}
