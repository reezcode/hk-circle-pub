import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/domain/models/approval_by_role_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_project_model.dart';

import '../models/notification_model.dart';
import '../models/user_profile_model.dart';

abstract class DashboardRepository {
  Future<UserProfileModel> getUserProfile();
  Future<RecapInvoiceModel> getRecapInvoice();
  Future<ApprovalByRoleModel> getApprovalByRole();
  Future<RecapInvoiceProjectModel> getRecapInvoiceProject(
      {String? searchQuery, String? division});
  Future<ParkInvoiceSummaryModel> getParkInvoiceSummary(String type);
  Future<ParkInvoiceListModel> getParkInvoiceList(
      String id, ParkInvoiceListRequest request);
  Future<PostInvoiceListModel> getPostInvoiceList(
      PostInvoiceListRequest request);
  Future<PostInvoiceSummaryModel> getPostInvoiceSummary();
  Future<List<NotificationModel>> getNotifications();
}
