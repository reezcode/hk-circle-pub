part of 'dashboard_bloc.dart';

abstract class DashboardEvent {}

class DashboardTabChanged extends DashboardEvent {
  final int tabIndex;

  DashboardTabChanged(this.tabIndex);
}

class DashboardInitialized extends DashboardEvent {}

class DashboardGetProfile extends DashboardEvent {}

class DashboardGetRecapInvoice extends DashboardEvent {}

class DashboardGetApprovalByRole extends DashboardEvent {}

class DashboardGetRecapInvoiceProject extends DashboardEvent {
  final String? searchQuery;
  final String? division;

  DashboardGetRecapInvoiceProject({this.searchQuery, this.division});
}

class DashboardGetParkInvoiceSummary extends DashboardEvent {
  final String type;

  DashboardGetParkInvoiceSummary(this.type);
}

class DashboardGetParkInvoiceList extends DashboardEvent {
  final String id;
  final ParkInvoiceListRequest request;
  final bool isLoadMore;

  DashboardGetParkInvoiceList(this.id, this.request, {this.isLoadMore = false});
}

class DashboardGetPostInvoiceSummary extends DashboardEvent {
  DashboardGetPostInvoiceSummary();
}

class DashboardGetPostInvoiceList extends DashboardEvent {
  final PostInvoiceListRequest request;
  final bool isLoadMore;

  DashboardGetPostInvoiceList(this.request, {this.isLoadMore = false});
}

class DashboardGetNotifications extends DashboardEvent {}

class DashboardRefreshNotifications extends DashboardEvent {}
