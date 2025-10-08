import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';

class StatsCard extends StatelessWidget {
  final String title;
  final String count;
  final Color color;

  const StatsCard({
    super.key,
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: context.rsP(mobile: 12), vertical: context.rsP(mobile: 8)),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.body.copyWith(
              fontSize: context.rsF(mobile: 12),
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            count,
            style: AppTextStyles.title.copyWith(
              color: AppColors.onPrimary,
              fontSize: context.rsF(mobile: 24),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
