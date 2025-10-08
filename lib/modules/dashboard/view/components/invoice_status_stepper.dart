import 'package:flutter/material.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';

class InvoiceStatusStepper extends StatelessWidget {
  final List<MilestoneUiModel> milestones;

  const InvoiceStatusStepper({
    super.key,
    required this.milestones,
  });

  @override
  Widget build(BuildContext context) {
    if (milestones.isEmpty) {
      return Row(
        children: List.generate(4, (index) {
          return [
            _buildStepItem(
              context: context,
              stepIndex: index,
              milestone: null,
            ),
            if (index < 3) _buildConnector(isActive: false, context: context),
          ];
        }).expand((x) => x).toList(),
      );
    }

    return Row(
      children: [
        for (int i = 0; i < milestones.length; i++) ...[
          _buildStepItem(
            context: context,
            stepIndex: i,
            milestone: milestones[i],
          ),
          if (i < milestones.length - 1)
            _buildConnector(
              context: context,
              isActive: _isConnectorActive(i),
            ),
        ],
      ],
    );
  }

  bool _isConnectorActive(int currentIndex) {
    if (currentIndex + 1 >= milestones.length) return false;

    final nextMilestone = milestones[currentIndex + 1];
    return nextMilestone.status == 'VERIFIED';
  }

  Widget _buildStepItem({
    required int stepIndex,
    required BuildContext context,
    MilestoneUiModel? milestone,
  }) {
    if (milestone == null) {
      return Icon(
        Remix.shield_fill,
        color: Colors.grey.shade300,
        size: context.rsF(mobile: 14),
      );
    }

    final bool isVerified = milestone.status == 'VERIFIED';
    final bool isUnverified = milestone.status == 'UNVERIFIED';

    if (isVerified) {
      return Icon(
        Remix.shield_check_fill,
        color: AppColors.success,
        size: context.rsF(mobile: 16),
      );
    } else if (isUnverified) {
      return Container(
        padding: EdgeInsets.all(context.rsP(mobile: 6)),
        decoration: BoxDecoration(
            color: const Color(0xFFFFF8E1),
            borderRadius: BorderRadius.circular(100)),
        child: Row(
          spacing: context.rsW(mobile: 4),
          children: [
            Icon(
              Remix.timer_fill,
              color: AppColors.warning,
              size: context.rsF(mobile: 14),
            ),
            Text(
              milestone.label,
              style: AppTextStyles.small.copyWith(
                color: AppColors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    } else {
      return Icon(
        Remix.shield_fill,
        color: Colors.grey.shade300,
        size: context.rsF(mobile: 14),
      );
    }
  }

  Widget _buildConnector(
      {required bool isActive, required BuildContext context}) {
    return Container(
      width: context.rsW(mobile: 8),
      height: context.rsH(mobile: 1),
      margin: EdgeInsets.symmetric(horizontal: context.rsP(mobile: 4)),
      decoration: BoxDecoration(
        color: isActive ? AppColors.success : AppColors.disabled,
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }
}
