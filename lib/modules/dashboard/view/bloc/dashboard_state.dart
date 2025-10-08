part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  final int currentTabIndex;
  final String title;
  final UserProfileUiModel? userProfile;
  final RecapInvoiceUiModel? recapInvoice;
  final ApprovalByRoleUIModel? approvalByRole;
  final RecapInvoiceProjectUiModel? recapInvoiceProject;
  final ParkInvoiceSummaryUiModel? parkInvoiceSummary;
  final ParkInvoiceListUiModel? parkInvoiceList;
  final PostInvoiceSummaryUiModel? postInvoiceSummary;
  final PostInvoiceListUiModel? postInvoiceList;

  const DashboardState({
    required this.currentTabIndex,
    this.title = '',
    this.userProfile,
    this.recapInvoice,
    this.approvalByRole,
    this.recapInvoiceProject,
    this.parkInvoiceSummary,
    this.parkInvoiceList,
    this.postInvoiceSummary,
    this.postInvoiceList,
  });

  DashboardTabUpdated toUpdated({
    int? tabIndex,
    String? title,
    UserProfileUiModel? userProfile,
    RecapInvoiceUiModel? recapInvoice,
    ApprovalByRoleUIModel? approvalByRole,
    RecapInvoiceProjectUiModel? recapInvoiceProject,
    ParkInvoiceSummaryUiModel? parkInvoiceSummary,
    ParkInvoiceListUiModel? parkInvoiceList,
    PostInvoiceSummaryUiModel? postInvoiceSummary,
    PostInvoiceListUiModel? postInvoiceList,
  }) {
    return DashboardTabUpdated(
      tabIndex: tabIndex ?? currentTabIndex,
      title: title ?? this.title,
      userProfile: userProfile ?? this.userProfile,
      recapInvoice: recapInvoice ?? this.recapInvoice,
      approvalByRole: approvalByRole ?? this.approvalByRole,
      recapInvoiceProject: recapInvoiceProject ?? this.recapInvoiceProject,
      parkInvoiceSummary: parkInvoiceSummary ?? this.parkInvoiceSummary,
      parkInvoiceList: parkInvoiceList ?? this.parkInvoiceList,
      postInvoiceSummary: postInvoiceSummary ?? this.postInvoiceSummary,
      postInvoiceList: postInvoiceList ?? this.postInvoiceList,
    );
  }

  DashboardLoading toLoading({
    int? tabIndex,
    UserProfileUiModel? userProfile,
    RecapInvoiceUiModel? recapInvoice,
    ApprovalByRoleUIModel? approvalByRole,
    RecapInvoiceProjectUiModel? recapInvoiceProject,
    ParkInvoiceSummaryUiModel? parkInvoiceSummary,
    ParkInvoiceListUiModel? parkInvoiceList,
  }) {
    return DashboardLoading(
      tabIndex: tabIndex ?? currentTabIndex,
      userProfile: userProfile ?? this.userProfile,
      recapInvoice: recapInvoice ?? this.recapInvoice,
      approvalByRole: approvalByRole ?? this.approvalByRole,
      recapInvoiceProject: recapInvoiceProject ?? this.recapInvoiceProject,
      parkInvoiceSummary: parkInvoiceSummary ?? this.parkInvoiceSummary,
      parkInvoiceList: parkInvoiceList ?? this.parkInvoiceList,
    );
  }

  DashboardError toError({
    required String error,
    int? tabIndex,
    UserProfileUiModel? userProfile,
    RecapInvoiceUiModel? recapInvoice,
    ApprovalByRoleUIModel? approvalByRole,
    RecapInvoiceProjectUiModel? recapInvoiceProject,
    ParkInvoiceSummaryUiModel? parkInvoiceSummary,
    ParkInvoiceListUiModel? parkInvoiceList,
  }) {
    return DashboardError(
        error: error,
        tabIndex: tabIndex ?? currentTabIndex,
        userProfile: userProfile ?? this.userProfile,
        recapInvoice: recapInvoice ?? this.recapInvoice,
        approvalByRole: approvalByRole ?? this.approvalByRole,
        recapInvoiceProject: recapInvoiceProject ?? this.recapInvoiceProject,
        parkInvoiceSummary: parkInvoiceSummary ?? this.parkInvoiceSummary,
        parkInvoiceList: parkInvoiceList ?? this.parkInvoiceList);
  }
}

class DashboardInitial extends DashboardState {
  const DashboardInitial() : super(currentTabIndex: 0);

  @override
  List<Object?> get props => [
        currentTabIndex,
        title,
        userProfile,
        recapInvoice,
        approvalByRole,
        recapInvoiceProject,
        parkInvoiceSummary,
        parkInvoiceList,
        postInvoiceSummary,
        postInvoiceList,
      ];
}

class DashboardTabUpdated extends DashboardState {
  const DashboardTabUpdated({
    required int tabIndex,
    required super.title,
    super.userProfile,
    super.recapInvoice,
    super.approvalByRole,
    super.recapInvoiceProject,
    super.parkInvoiceSummary,
    super.parkInvoiceList,
    super.postInvoiceSummary,
    super.postInvoiceList,
  }) : super(currentTabIndex: tabIndex);

  @override
  List<Object?> get props => [
        currentTabIndex,
        title,
        userProfile,
        recapInvoice,
        approvalByRole,
        recapInvoiceProject,
        parkInvoiceSummary,
        parkInvoiceList,
        postInvoiceSummary,
        postInvoiceList,
      ];
}

class DashboardLoading extends DashboardState {
  const DashboardLoading({
    required int tabIndex,
    super.userProfile,
    super.recapInvoice,
    super.approvalByRole,
    super.recapInvoiceProject,
    super.parkInvoiceSummary,
    super.parkInvoiceList,
    super.postInvoiceSummary,
    super.postInvoiceList,
  }) : super(currentTabIndex: tabIndex);

  @override
  List<Object?> get props => [
        currentTabIndex,
        title,
        userProfile,
        recapInvoice,
        approvalByRole,
        recapInvoiceProject,
        parkInvoiceSummary,
        parkInvoiceList,
        postInvoiceSummary,
        postInvoiceList,
      ];
}

class DashboardError extends DashboardState {
  final String error;

  const DashboardError({
    required this.error,
    required int tabIndex,
    super.userProfile,
    super.recapInvoice,
    super.approvalByRole,
    super.recapInvoiceProject,
    super.parkInvoiceSummary,
    super.parkInvoiceList,
    super.postInvoiceSummary,
    super.postInvoiceList,
  }) : super(currentTabIndex: tabIndex);

  @override
  List<Object?> get props => [
        currentTabIndex,
        title,
        userProfile,
        recapInvoice,
        error,
        approvalByRole,
        recapInvoiceProject,
        parkInvoiceSummary,
        parkInvoiceList,
        postInvoiceSummary,
        postInvoiceList,
      ];
}
