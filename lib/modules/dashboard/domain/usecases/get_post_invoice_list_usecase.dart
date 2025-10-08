import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@UseCase()
class GetPostInvoiceListUsecase {
  @Autowired()
  late DashboardRepository repository;

  Future<PostInvoiceListModel> call(PostInvoiceListRequest request) async {
    return await repository.getPostInvoiceList(request);
  }
}
