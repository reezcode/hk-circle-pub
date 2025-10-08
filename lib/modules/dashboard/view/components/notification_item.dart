import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/dashboard/domain/models/notification_model.dart';
import 'package:remixicon/remixicon.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      margin: EdgeInsets.only(bottom: context.rsP(mobile: 12)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.disabled.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          _buildIcon(context),
          SizedBox(width: context.rsW(mobile: 12)),
          Expanded(
            child: _buildContent(context),
          ),
          SizedBox(width: context.rsW(mobile: 12)),
          _buildDateAndAction(context),
        ],
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    final iconColor =
        notification.isParkInvoice ? AppColors.primary : AppColors.success;

    return Icon(
      notification.isParkInvoice ? Remix.task_fill : Remix.shield_check_fill,
      color: iconColor,
      size: context.rsF(mobile: 32),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          notification.title,
          style: AppTextStyles.body.copyWith(
            fontSize: context.rsF(mobile: 12),
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: context.rsH(mobile: 4)),
        Text(
          notification.projectName,
          style: AppTextStyles.small.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: context.rsH(mobile: 2)),
        Text(
          notification.subtitle,
          style: AppTextStyles.small.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDateAndAction(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          notification.formattedDate,
          style: AppTextStyles.small.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          notification.formattedTime,
          style: AppTextStyles.small.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: context.rsH(mobile: 8)),
        GestureDetector(
          onTap: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Lihat',
                style: AppTextStyles.small.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: context.rsW(mobile: 4)),
              Icon(
                Remix.arrow_right_line,
                color: AppColors.primary,
                size: context.rsF(mobile: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
