import 'package:hk_circle/modules/dashboard/data/entity/approval_by_role_response.dart';

class ApprovalByRoleModel {
  final List<ApprovalTotal> approvalTotals;

  ApprovalByRoleModel({required this.approvalTotals});

  factory ApprovalByRoleModel.fromEntity(ApprovalByRoleResponse response) {
    final data = response.data ?? [];

    final approvalTotals = data
        .map<ApprovalTotal>((item) => ApprovalTotal(
              total: item.total ?? 0,
              role: item.nama ?? '',
            ))
        .toList();

    return ApprovalByRoleModel(approvalTotals: approvalTotals);
  }
}

class ApprovalTotal {
  final int total;
  final String role;

  ApprovalTotal({required this.total, required this.role});
}
