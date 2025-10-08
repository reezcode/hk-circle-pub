class PostInvoiceSummaryModel {
  final int total;
  final int uncompleted;
  final int completed;

  const PostInvoiceSummaryModel({
    required this.total,
    required this.uncompleted,
    required this.completed,
  });

  factory PostInvoiceSummaryModel.fromEntity(dynamic response) {
    final data = response?.data;

    return PostInvoiceSummaryModel(
      total: data?.total ?? 0,
      uncompleted: data?.uncompleted ?? 0,
      completed: data?.completed ?? 0,
    );
  }
}
