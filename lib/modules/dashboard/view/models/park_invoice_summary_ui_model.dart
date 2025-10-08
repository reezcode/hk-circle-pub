import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_summary_model.dart';

class ParkInvoiceSummaryUiModel {
  final String totalCount;
  final String inProgressCount;
  final String completedCount;

  const ParkInvoiceSummaryUiModel({
    required this.totalCount,
    required this.inProgressCount,
    required this.completedCount,
  });

  factory ParkInvoiceSummaryUiModel.fromModel(ParkInvoiceSummaryModel model) {
    return ParkInvoiceSummaryUiModel(
      totalCount: model.total.toString(),
      inProgressCount: model.uncompleted.toString(),
      completedCount: model.completed.toString(),
    );
  }

  factory ParkInvoiceSummaryUiModel.skeleton() {
    return const ParkInvoiceSummaryUiModel(
      totalCount: '--',
      inProgressCount: '--',
      completedCount: '--',
    );
  }
}
