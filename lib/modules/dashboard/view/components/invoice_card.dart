import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_status_stepper.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';

class InvoiceCard extends StatelessWidget with DiCore, DiMixin {
  final String companyName;
  final String amount;
  final String bapNumber;
  final String project;
  final String status;
  final String projectId;
  final bool canVerify;
  final String docType;
  final String invType;
  final String division;
  final String contractType;
  final List<MilestoneUiModel>? milestones;

  const InvoiceCard({
    super.key,
    required this.companyName,
    required this.amount,
    required this.bapNumber,
    required this.project,
    required this.status,
    required this.projectId,
    required this.invType,
    required this.canVerify,
    required this.division,
    required this.contractType,
    required this.docType,
    this.milestones,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        routerService.push(InvoiceDetailRoute(
            projectId: projectId, docType: docType, invType: invType));
      },
      child: Container(
        padding: EdgeInsets.all(context.rsP(mobile: 16)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.disabled.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.rsH(mobile: 8),
          children: [
            _buildHeader(context),
            _buildBapNumber(context),
            Divider(
              color: AppColors.disabled.withValues(alpha: 0.5),
            ),
            _buildProjectInfo(context),
            InvoiceStatusStepper(
              milestones: milestones ?? [],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildStatusBadge(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            companyName,
            style: AppTextStyles.heading3.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Text(
          amount,
          style: AppTextStyles.body.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildBapNumber(BuildContext context) {
    return Text(
      bapNumber,
      style: AppTextStyles.small.copyWith(
        color: AppColors.error,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildProjectInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.rsH(mobile: 4),
      children: [
        Text(contractType,
            style: AppTextStyles.small.copyWith(
              fontSize: context.rsF(mobile: 10),
              color: AppColors.textSecondary,
            )),
        Text(
          project,
          style: AppTextStyles.body.copyWith(
            fontSize: context.rsF(mobile: 14),
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        Text(division,
            style: AppTextStyles.small.copyWith(
              fontSize: context.rsF(mobile: 13),
              color: const Color.fromARGB(255, 7, 6, 6),
            )),
      ],
    );
  }

  Widget _buildStatusBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.rsP(mobile: 16),
        vertical: context.rsP(mobile: 8),
      ),
      decoration: BoxDecoration(
        color: canVerify ? AppColors.success : AppColors.disabled,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Verifikasi',
            style: AppTextStyles.small.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: context.rsW(mobile: 4)),
          Icon(
            Icons.arrow_forward,
            color: AppColors.onPrimary,
            size: context.rsF(mobile: 16),
          ),
        ],
      ),
    );
  }
}
