import 'package:flutter/material.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';

class DocumentHeader extends StatelessWidget {
  final String title;
  final String verificationInfo;
  final String verifiedBy;

  const DocumentHeader({
    super.key,
    required this.title,
    required this.verificationInfo,
    required this.verifiedBy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
          left: context.rsP(mobile: 20),
          right: context.rsP(mobile: 20),
          top: context.rsP(mobile: 8),
          bottom: context.rsP(mobile: 20)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(
            color: AppColors.gray200,
            width: context.rsW(mobile: 1),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.title.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: context.rsF(mobile: 24),
            ),
          ),
          8.vGap,
          (verifiedBy != '-')
              ? RichText(
                  text: TextSpan(
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: context.rsF(mobile: 14),
                    ),
                    children: _buildVerificationSpans(),
                  ),
                )
              : Text(
                  'Dokumen belum ditandai',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    fontStyle: FontStyle.italic,
                    fontSize: context.rsF(mobile: 14),
                  ),
                ),
        ],
      ),
    );
  }

  List<TextSpan> _buildVerificationSpans() {
    final parts = verificationInfo.split(verifiedBy);
    if (parts.length != 2) {
      return [TextSpan(text: verificationInfo)];
    }

    return [
      TextSpan(text: parts[0]),
      TextSpan(
        text: verifiedBy,
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
      TextSpan(text: parts[1]),
    ];
  }
}
