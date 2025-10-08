import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/config/endpoint.dart';
import 'package:hk_circle/core/network/rs_api.dart';
import 'package:hk_circle/modules/dashboard/data/entity/approval_by_role_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/divisi_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/jenis_kontrak_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/park_invoice_list_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/park_invoice_summary_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/post_invoice_list_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/post_invoice_summary_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/proyek_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/recap_invoice_project_response.dart';
import 'package:hk_circle/modules/dashboard/data/entity/recap_invoice_response.dart';
import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';

import '../entity/notification_response.dart';
import '../entity/user_response.dart';

@DataSource()
class DashboardDatasource with DiCore {
  Future<UserResponse> getUserProfile() async {
    final res = await get<RsAPI>().fetch<UserResponse>(
      endpoint: Endpoint.me,
      fromJson: (json) => UserResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<RecapInvoiceResponse> getRecapInvoice() async {
    final res = await get<RsAPI>().fetch<RecapInvoiceResponse>(
      endpoint: Endpoint.recapInvoice,
      fromJson: (json) => RecapInvoiceResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<ApprovalByRoleResponse> getApprovalByRole() async {
    final res = await get<RsAPI>().fetch<ApprovalByRoleResponse>(
      endpoint: Endpoint.approvalByRole,
      fromJson: (json) => ApprovalByRoleResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<RecapInvoiceProjectResponse> getRecapInvoiceProject({
    String? searchQuery,
    String? division,
  }) async {
    final res = await get<RsAPI>().fetch<RecapInvoiceProjectResponse>(
      endpoint: Endpoint.recapInvoiceProject,
      queryParameters: {
        'search': searchQuery,
        'divisi_kode': division,
      },
      fromJson: (json) => RecapInvoiceProjectResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<ParkInvoiceSummaryResponse> getParkInvoiceSummary(String type) async {
    final res = await get<RsAPI>().fetch<ParkInvoiceSummaryResponse>(
      endpoint: '${Endpoint.parkInvoiceSummary}/$type/summary',
      fromJson: (json) => ParkInvoiceSummaryResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<ParkInvoiceListResponse> getParkInvoiceList(
    String id,
    ParkInvoiceListRequest request,
  ) async {
    final res = await get<RsAPI>().fetch<ParkInvoiceListResponse>(
      endpoint: '${Endpoint.parkInvoiceList}/$id/list',
      queryParameters: request.toMap(),
      fromJson: (json) => ParkInvoiceListResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<PostInvoiceListResponse> getPostInvoiceList(
    PostInvoiceListRequest request,
  ) async {
    final res = await get<RsAPI>().fetch<PostInvoiceListResponse>(
      endpoint: Endpoint.postInvoiceList,
      queryParameters: request.toMap(),
      fromJson: (json) => PostInvoiceListResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<PostInvoiceSummaryResponse> getPostInvoiceSummary() async {
    final res = await get<RsAPI>().fetch<PostInvoiceSummaryResponse>(
      endpoint: Endpoint.postInvoiceSummary,
      fromJson: (json) => PostInvoiceSummaryResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<DivisiResponse> getDivisiDataset({String? search}) async {
    final Map<String, dynamic> queryParams = {};
    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    final res = await get<RsAPI>().fetch<DivisiResponse>(
      endpoint: Endpoint.divisiDataset,
      queryParameters: queryParams,
      fromJson: (json) => DivisiResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<ProyekResponse> getProyekDataset(String divisiKode,
      {String? search}) async {
    final Map<String, dynamic> queryParams = {};
    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    final res = await get<RsAPI>().fetch<ProyekResponse>(
      endpoint: Endpoint.proyekDataset(divisiKode),
      queryParameters: queryParams,
      fromJson: (json) => ProyekResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<JenisKontrakResponse> getJenisKontrakDataset({String? search}) async {
    final Map<String, dynamic> queryParams = {};
    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    final res = await get<RsAPI>().fetch<JenisKontrakResponse>(
      endpoint: Endpoint.jenisKontrakDataset,
      queryParameters: queryParams,
      fromJson: (json) => JenisKontrakResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }

  Future<NotificationResponse> getNotifications() async {
    final res = await get<RsAPI>().fetch<NotificationResponse>(
      endpoint: Endpoint.notificationList,
      fromJson: (json) => NotificationResponse.fromJson(json),
    );

    if (res.isSuccess) {
      return res.getData();
    } else {
      throw Exception(res.getErrorMessage());
    }
  }
}
