import 'package:hk_circle/modules/dashboard/domain/models/approval_by_role_model.dart';

class ApprovalByRoleUIModel {
  final int max;
  final List<ApprovalTotalUIModel> approvalTotals;

  ApprovalByRoleUIModel({required this.max, required this.approvalTotals});

  factory ApprovalByRoleUIModel.fromModel(ApprovalByRoleModel model) {
    final maxTotal = model.approvalTotals.isNotEmpty
        ? model.approvalTotals
            .map((approval) => approval.total)
            .reduce((a, b) => a > b ? a : b)
        : 0;

    final approvalTotals = model.approvalTotals
        .map((approval) => ApprovalTotalUIModel(
              total: approval.total,
              role: approval.role,
            ))
        .toList();

    return ApprovalByRoleUIModel(max: maxTotal, approvalTotals: approvalTotals);
  }
}

class ApprovalTotalUIModel {
  final int total;
  final String role;

  ApprovalTotalUIModel({required this.total, required this.role});
}
