import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/verification_model.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';

class VerificationStatusContent extends StatelessWidget {
  final List<VerificationStepUiModel> verificationSteps;
  const VerificationStatusContent({super.key, required this.verificationSteps});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: context.rsW(mobile: 24),
                  height: context.rsW(mobile: 24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFF9500),
                  ),
                  child: Icon(
                    Icons.verified_user,
                    color: Colors.white,
                    size: context.rsF(mobile: 14),
                  ),
                ),
                Container(
                  width: context.rsW(mobile: 2),
                  height: context.rsH(mobile: 16),
                  margin: EdgeInsets.only(
                      top: context.rsP(mobile: 8),
                      bottom: context.rsP(mobile: 4)),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9500),
                  ),
                ),
              ],
            ),
            12.hGap,
            Expanded(
              child: Container(
                padding: EdgeInsets.only(
                    top: context.rsP(mobile: 2),
                    bottom: context.rsP(mobile: 16)),
                child: Text(
                  'Verification',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: context.rsF(mobile: 14),
                  ),
                ),
              ),
            ),
          ],
        ),
        4.vGap,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: verificationSteps.length,
          separatorBuilder: (context, index) => 0.vGap,
          itemBuilder: (context, index) {
            final step = verificationSteps[index];
            final isLast = index == verificationSteps.length - 1;

            return _buildVerificationStep(step, isLast);
          },
        ),
      ],
    );
  }

  Widget _buildVerificationStep(VerificationStepUiModel step, bool isLast) {
    return Builder(
      builder: (context) => IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Column(
            children: [
              Container(
                width: context.rsW(mobile: 24),
                height: context.rsW(mobile: 24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getStatusColor(step.status),
                ),
                child: Icon(
                  _getStatusIcon(step.status),
                  color: Colors.white,
                  size: context.rsF(mobile: 14),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: context.rsW(mobile: 2),
                    margin: EdgeInsets.only(
                        top: context.rsP(mobile: 8),
                        bottom: context.rsP(mobile: 8)),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9500),
                    ),
                  ),
                ),
            ],
          ),
          12.hGap,
          Expanded(
            child: Container(
              padding:
                  EdgeInsets.only(bottom: isLast ? 0 : context.rsP(mobile: 12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Tooltip(
                        message: step.name,
                        child: Container(
                          constraints: BoxConstraints(
                              maxWidth: context.rsW(mobile: 200)),
                          padding: EdgeInsets.only(top: context.rsP(mobile: 4)),
                          child: Text(
                            step.name,
                            style: AppTextStyles.body.copyWith(
                              color: AppColors.textPrimary,
                              fontSize: context.rsF(mobile: 13),
                            ),
                          ),
                        ),
                      ),
                      _buildStatusBadge(step.status),
                    ],
                  ),
                  if (step.status == VerificationStatus.verified) ...[
                    8.vGap,
                    Text(
                      'Diverifikasi oleh: ${step.verificator}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: context.rsF(mobile: 12),
                      ),
                    ),
                  ],
                  if (step.status == VerificationStatus.rejected) ...[
                    8.vGap,
                    Text(
                      'Ditolak oleh: ${step.verificator}',
                      style: AppTextStyles.small.copyWith(
                        color: AppColors.error,
                        fontSize: context.rsF(mobile: 12),
                      ),
                    ),
                    // if (step.rejectionReason != null) ...[
                    //   4.vGap,
                    //   Text(
                    //     'Alasan: ${step.rejectionReason}',
                    //     style: AppTextStyles.small.copyWith(
                    //       color: AppColors.textSecondary,
                    //       fontSize: context.rsF(mobile: 12),
                    //     ),
                    //   ),
                    // ],
                  ],
                ],
              ),
            ),
          )
        ]),
      ),
    );
  }

  Widget _buildStatusBadge(VerificationStatus status) {
    Color backgroundColor;
    Color textColor;
    String text;
    IconData icon;

    switch (status) {
      case VerificationStatus.verified:
        backgroundColor = AppColors.success.withValues(alpha: 0.1);
        textColor = AppColors.success;
        text = 'Terverifikasi';
        icon = Icons.check_circle;
        break;
      case VerificationStatus.pending:
        backgroundColor = const Color(0xFFFFB800).withValues(alpha: 0.1);
        textColor = const Color(0xFFFFB800);
        text = 'Menunggu Verifikasi';
        icon = Icons.schedule;
        break;
      case VerificationStatus.rejected:
        backgroundColor = AppColors.error.withValues(alpha: 0.1);
        textColor = AppColors.error;
        text = 'Ditolak';
        icon = Icons.cancel;
      case VerificationStatus.none:
        backgroundColor = AppColors.disabled.withValues(alpha: 0.1);
        textColor = AppColors.disabled;
        text = 'Belum Diverifikasi';
        icon = Icons.hourglass_empty;
        break;
    }

    return Builder(builder: (context) {
      return Container(
        padding: EdgeInsets.symmetric(
            horizontal: context.rsP(mobile: 8),
            vertical: context.rsP(mobile: 6)),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: textColor.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: context.rsW(mobile: 4),
          children: [
            Icon(
              icon,
              color: textColor,
              size: context.rsF(mobile: 14),
            ),
            Text(
              text,
              style: AppTextStyles.small.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: context.rsF(mobile: 10),
              ),
            ),
          ],
        ),
      );
    });
  }

  Color _getStatusColor(VerificationStatus status) {
    switch (status) {
      case VerificationStatus.verified:
        return AppColors.success;
      case VerificationStatus.pending:
        return const Color(0xFFFFB800);
      case VerificationStatus.rejected:
        return AppColors.error;
      case VerificationStatus.none:
        return AppColors.disabled;
    }
  }

  IconData _getStatusIcon(VerificationStatus status) {
    switch (status) {
      case VerificationStatus.verified:
        return Icons.check;
      case VerificationStatus.pending:
        return Icons.schedule;
      case VerificationStatus.rejected:
        return Icons.close;
      case VerificationStatus.none:
        return Icons.hourglass_empty;
    }
  }
}
