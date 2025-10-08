class ParkInvoiceSummaryModel {
  final int total;
  final int uncompleted;
  final int completed;

  const ParkInvoiceSummaryModel({
    required this.total,
    required this.uncompleted,
    required this.completed,
  });

  factory ParkInvoiceSummaryModel.fromEntity(dynamic response) {
    final data = response?.data;

    return ParkInvoiceSummaryModel(
      total: data?.total ?? 0,
      uncompleted: data?.uncompleted ?? 0,
      completed: data?.completed ?? 0,
    );
  }
}
