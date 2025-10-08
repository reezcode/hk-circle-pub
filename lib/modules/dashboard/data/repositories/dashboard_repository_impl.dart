import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/data/sources/dashboard_datasource.dart';
import 'package:hk_circle/modules/dashboard/domain/models/approval_by_role_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/notification_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_project_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/user_profile_model.dart';
import 'package:hk_circle/modules/dashboard/domain/repositories/dashboard_repository.dart';

@Repository()
class DashboardRepositoryImpl implements DashboardRepository {
  @Autowired()
  late DashboardDatasource datasource;

  @override
  Future<UserProfileModel> getUserProfile() async {
    final entity = await datasource.getUserProfile();
    return UserProfileModel.fromEntity(entity);
  }

  @override
  Future<RecapInvoiceModel> getRecapInvoice() async {
    final entity = await datasource.getRecapInvoice();
    return RecapInvoiceModel.fromEntity(entity);
  }

  @override
  Future<ApprovalByRoleModel> getApprovalByRole() async {
    final entity = await datasource.getApprovalByRole();
    return ApprovalByRoleModel.fromEntity(entity);
  }

  @override
  Future<RecapInvoiceProjectModel> getRecapInvoiceProject(
      {String? searchQuery, String? division}) async {
    final entity = await datasource.getRecapInvoiceProject(
      searchQuery: searchQuery,
      division: division,
    );
    return RecapInvoiceProjectModel.fromEntity(entity);
  }

  @override
  Future<ParkInvoiceSummaryModel> getParkInvoiceSummary(String type) async {
    final entity = await datasource.getParkInvoiceSummary(type);
    return ParkInvoiceSummaryModel.fromEntity(entity);
  }

  @override
  Future<ParkInvoiceListModel> getParkInvoiceList(
      String id, ParkInvoiceListRequest request) async {
    final entity = await datasource.getParkInvoiceList(id, request);
    return ParkInvoiceListModel.fromEntity(entity);
  }

  @override
  Future<PostInvoiceListModel> getPostInvoiceList(
      PostInvoiceListRequest request) async {
    final entity = await datasource.getPostInvoiceList(request);
    return PostInvoiceListModel.fromEntity(entity);
  }

  @override
  Future<PostInvoiceSummaryModel> getPostInvoiceSummary() async {
    final entity = await datasource.getPostInvoiceSummary();
    return PostInvoiceSummaryModel.fromEntity(entity);
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final response = await datasource.getNotifications();
    return response.data
        .map((entity) => NotificationModel.fromEntity(entity))
        .toList();
  }
}
