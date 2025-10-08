import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:remixicon/remixicon.dart';

class DocumentActions extends StatelessWidget {
  final VoidCallback onReject;
  final VoidCallback onApprove;

  const DocumentActions({
    super.key,
    required this.onReject,
    required this.onApprove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 20)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gray300.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        spacing: 16,
        children: [
          Expanded(
            child: _buildActionButton(
              context: context,
              label: 'Tidak Valid',
              icon: Remix.close_line,
              backgroundColor: AppColors.surface,
              borderColor: AppColors.error,
              textColor: AppColors.error,
              onTap: onReject,
            ),
          ),
          Expanded(
            child: _buildActionButton(
              context: context,
              label: 'Dokumen Valid',
              icon: Remix.check_line,
              backgroundColor: AppColors.success,
              borderColor: AppColors.success,
              textColor: AppColors.onPrimary,
              onTap: onApprove,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color borderColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: context.rsP(mobile: 16)),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width: context.rsW(mobile: 2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: textColor,
              size: context.rsF(mobile: 20),
            ),
            8.hGap,
            Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
