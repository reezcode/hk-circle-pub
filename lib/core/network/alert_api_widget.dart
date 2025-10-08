import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:remixicon/remixicon.dart';

class AlertApiWidget {
  static void showErrorDialog({
    required BuildContext context,
    required String message,
    String? title,
    VoidCallback? onPressed,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (context) => _ErrorDialog(
        title: title ?? 'Warning',
        message: message,
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
      ),
    );
  }
}

class _ErrorDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onPressed;

  const _ErrorDialog({
    required this.title,
    required this.message,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: context.rsP(mobile: 24)),
          constraints: BoxConstraints(
            maxWidth: ResponsiveUtils.getResponsiveWidth(context,
                    mobile: 400, tablet: 450, desktop: 500) ??
                400,
            minWidth: 280,
          ),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.textPrimary.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: AppColors.textPrimary.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context),
              _buildContent(context),
              _buildActions(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.rsP(mobile: 24),
        context.rsP(mobile: 24),
        context.rsP(mobile: 24),
        context.rsP(mobile: 16),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(context.rsP(mobile: 12)),
            decoration: BoxDecoration(
              color: AppColors.warning100.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Remix.error_warning_line,
              color: AppColors.warning,
              size: ResponsiveUtils.getResponsiveIconSize(context, mobile: 24),
            ),
          ),
          SizedBox(width: context.rsP(mobile: 16)),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.subtitle.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: context.rsP(mobile: 24)),
      child: Text(
        message,
        style: AppTextStyles.body.copyWith(
          color: AppColors.textSecondary,
          height: 1.5,
        ),
        textAlign: TextAlign.left,
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        context.rsP(mobile: 24),
        context.rsP(mobile: 24),
        context.rsP(mobile: 24),
        context.rsP(mobile: 24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _buildActionButton(context),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: context.rsP(mobile: 24),
            vertical: context.rsP(mobile: 12),
          ),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'OK',
            style: AppTextStyles.body.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
