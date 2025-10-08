import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetPostInvoiceSummaryUsecase {
  @Autowired()
  late DashboardRepository repository;

  Future<PostInvoiceSummaryModel> call() async {
    return await repository.getPostInvoiceSummary();
  }
}
