import 'package:dire_di_flutter/dire_di.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/skeleton_warp.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/gen/strings.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/components/main_tabs.dart';
import 'package:hk_circle/modules/dashboard/view/components/project_list.dart';
import 'package:hk_circle/modules/dashboard/view/models/approval_by_role_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_project_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/user_profile_ui_model.dart';

class HomeSection extends StatefulWidget {
  const HomeSection({super.key});

  @override
  State<HomeSection> createState() => _HomeSectionState();
}

class _SelectedInvoiceData {
  final String total;
  final String verified;
  final String inProcess;
  final double totalValue;
  final double verifiedValue;
  final double inProcessValue;

  const _SelectedInvoiceData({
    required this.total,
    required this.verified,
    required this.inProcess,
    required this.totalValue,
    required this.verifiedValue,
    required this.inProcessValue,
  });
}

class _HomeSectionState extends State<HomeSection> with DiCore, DiMixin {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      bloc: dashboardBloc,
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(context.rsP(mobile: 16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: context.rsP(mobile: 16),
            children: [
              _buildUserInfoSection(state),
              _buildInvoiceSection(state),
              _buildDocumentStatusSection(state),
              // _buildApprovalByRoleSection(state),
              _buildProjectListSection(state)
            ],
          ),
        );
      },
    );
  }

  _SelectedInvoiceData _getSelectedInvoiceData(
      RecapInvoiceUiModel? recapInvoice) {
    if (recapInvoice == null) {
      return const _SelectedInvoiceData(
        total: '0',
        verified: '0',
        inProcess: '0',
        totalValue: 1.0,
        verifiedValue: 1.0,
        inProcessValue: 1.0,
      );
    }

    final bool isParkInvoice = selectedIndex == 0;

    final total = isParkInvoice
        ? recapInvoice.parkInvoiceTotal
        : recapInvoice.postInvoiceTotal;
    final verified = isParkInvoice
        ? recapInvoice.parkInvoiceVerified
        : recapInvoice.postInvoiceVerified;
    final inProcess = isParkInvoice
        ? recapInvoice.parkInvoiceInProcess
        : recapInvoice.postInvoiceInProcess;

    return _SelectedInvoiceData(
      total: total,
      verified: verified,
      inProcess: inProcess,
      totalValue: double.tryParse(total) ?? 0,
      verifiedValue: double.tryParse(verified) ?? 0,
      inProcessValue: double.tryParse(inProcess) ?? 0,
    );
  }

  // SKELETON WARPERS
  Widget _buildUserInfoSection(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        isLoading: state.userProfile == null,
        errorMessage: (state is DashboardError) ? state.error : '',
        onRetry: () {
          dashboardBloc.add(DashboardGetProfile());
        },
        child: _buildUserInfoCard(
            state.userProfile ?? UserProfileUiModel.skeleton()));
  }

  Widget _buildInvoiceSection(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        isLoading: state.recapInvoice == null,
        errorMessage: (state is DashboardError) ? state.error : '',
        onRetry: () {
          dashboardBloc.add(DashboardGetRecapInvoice());
        },
        child: _buildInvoice(
            state.recapInvoice ?? RecapInvoiceUiModel.skeleton()));
  }

  Widget _buildDocumentStatusSection(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        isLoading: state.recapInvoice == null,
        errorMessage: (state is DashboardError) ? state.error : '',
        onRetry: () {
          dashboardBloc.add(DashboardGetRecapInvoice());
        },
        child: _buildDocumentStatus(
            state.recapInvoice ?? RecapInvoiceUiModel.skeleton()));
  }

  Widget _buildApprovalByRoleSection(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        isLoading: state.approvalByRole == null,
        errorMessage: (state is DashboardError) ? state.error : '',
        onRetry: () {
          dashboardBloc.add(DashboardGetApprovalByRole());
        },
        child: _buildApprovalByRole(context, state.approvalByRole));
  }

  Widget _buildProjectListSection(DashboardState state) {
    return SkeletonWarp(
        errorWhen: state is DashboardError,
        isLoading: state.recapInvoiceProject == null,
        errorMessage: (state is DashboardError) ? state.error : '',
        onRetry: () {
          dashboardBloc.add(DashboardGetRecapInvoiceProject());
        },
        child: ProjectList(
            isBordered: true,
            projects: state.recapInvoiceProject ??
                RecapInvoiceProjectUiModel.skeleton()));
  }

  // WIDGET CONTENT
  Widget _buildUserInfoCard(UserProfileUiModel userInfo) {
    final name = userInfo.fullName;
    final position = userInfo.position;
    final parkInvoiceCount = userInfo.unverifiedParkInvoice;
    final postInvoiceCount = userInfo.unverifiedPostInvoice;

    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 20)),
      decoration: BoxDecoration(
        color: AppColors.disabled.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.subtitle.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      position,
                      style: AppTextStyles.description,
                    ),
                  ],
                ),
              ),
              Container(
                width: context.rsW(mobile: 50),
                height: context.rsH(mobile: 50),
                decoration: BoxDecoration(
                  color: AppColors.disabled,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    name.split(' ').map((e) => e[0]).join('').toUpperCase(),
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: context.rsP(mobile: 16)),
            padding: EdgeInsets.symmetric(
                vertical: context.rsP(mobile: 12),
                horizontal: context.rsP(mobile: 16)),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.primary100,
            ),
            child: Column(
              spacing: context.rsP(mobile: 8),
              children: [
                Row(
                  spacing: context.rsP(mobile: 8),
                  children: [
                    Text(
                      parkInvoiceCount.toString(),
                      style: AppTextStyles.title,
                    ),
                    Text("Park Invoice perlu Anda verifikasi",
                        style: AppTextStyles.body
                            .copyWith(fontSize: context.rsF(mobile: 12))),
                  ],
                ),
                Row(
                  spacing: context.rsP(mobile: 8),
                  children: [
                    Text(
                      postInvoiceCount.toString(),
                      style: AppTextStyles.title,
                    ),
                    Text("Post Invoice perlu Anda verifikasi",
                        style: AppTextStyles.body
                            .copyWith(fontSize: context.rsF(mobile: 12))),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoice(RecapInvoiceUiModel userInfo) {
    final parkInvoiceCount = userInfo.parkInvoiceTotal;
    final postInvoiceCount = userInfo.postInvoiceTotal;

    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.disabled.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.strings.dashboard.sections.invoice,
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          16.vGap,
          Row(
            children: [
              Expanded(
                child: _buildInvoiceCard(
                  context,
                  title: t.strings.dashboard.invoiceStats.parkInvoice,
                  count: parkInvoiceCount,
                  color: AppColors.error,
                ),
              ),
              SizedBox(width: context.rsP(mobile: 12)),
              Expanded(
                child: _buildInvoiceCard(
                  context,
                  title: t.strings.dashboard.invoiceStats.postInvoice,
                  count: postInvoiceCount,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceCard(
    BuildContext context, {
    required String title,
    required String count,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: context.rsP(mobile: 16),
          vertical: context.rsP(mobile: 8)),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.body.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            count,
            style: AppTextStyles.title.copyWith(
              color: AppColors.onPrimary,
              fontSize: context.rsF(mobile: 24),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentStatus(RecapInvoiceUiModel? recapInvoice) {
    final selectedData = _getSelectedInvoiceData(recapInvoice);

    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.disabled.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.strings.dashboard.sections.statusDocument,
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          8.vGap,
          MainTabs(
              selectedIndex: selectedIndex,
              tabs: [
                t.strings.dashboard.invoiceStats.parkInvoice,
                t.strings.dashboard.invoiceStats.postInvoice
              ],
              // paddingHorizontal: 32.w,
              onTabChanged: (idx) {
                setState(() {
                  selectedIndex = idx;
                });
              }),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: context.rsP(mobile: 8),
            children: [
              Expanded(
                  child: SizedBox(
                      height: context.rsH(mobile: 130),
                      child: _buildPieChart(context, selectedData))),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: context.rsP(mobile: 4),
                  children: [
                    _buildLegendItem(
                      context,
                      color: AppColors.textSecondary,
                      label: t.strings.dashboard.documentStatus.total,
                      value: selectedData.total,
                    ),
                    _buildLegendItem(
                      context,
                      color: AppColors.success,
                      label: t.strings.dashboard.documentStatus.verified,
                      value: selectedData.verified,
                    ),
                    _buildLegendItem(
                      context,
                      color: AppColors.error,
                      label: t.strings.dashboard.documentStatus.inProcess,
                      value: selectedData.inProcess,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart(
      BuildContext context, _SelectedInvoiceData selectedData) {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
            value: selectedData.verifiedValue,
            color: AppColors.success,
            radius: 30,
            showTitle: false,
          ),
          PieChartSectionData(
            value: selectedData.inProcessValue,
            color: AppColors.error,
            radius: 30,
            showTitle: false,
          ),
          PieChartSectionData(
            value: (selectedData.totalValue -
                    selectedData.verifiedValue -
                    selectedData.inProcessValue)
                .clamp(0.0, double.infinity),
            color: AppColors.disabled.withValues(alpha: 0.3),
            radius: 30,
            showTitle: false,
          ),
        ],
        sectionsSpace: 2,
        centerSpaceRadius: 25,
        startDegreeOffset: -90,
      ),
    );
  }

  Widget _buildLegendItem(
    BuildContext context, {
    required Color color,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: context.rsW(mobile: 12),
          height: context.rsH(mobile: 12),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: context.rsP(mobile: 8)),
        Text(
          label,
          style: AppTextStyles.small.copyWith(color: AppColors.textSecondary),
        ),
        SizedBox(width: context.rsP(mobile: 8)),
        Text(
          value,
          style: AppTextStyles.small.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildApprovalByRole(
      BuildContext context, ApprovalByRoleUIModel? approvalByRole) {
    final maxValue = approvalByRole?.max ?? 50;

    final scaleSteps = 6;
    final stepValue = maxValue / (scaleSteps - 1);

    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.rsP(mobile: 12)),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.rsP(mobile: 8),
        children: [
          Text(
            t.strings.dashboard.sections.approvalRole,
            style: AppTextStyles.small.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(scaleSteps, (index) {
              final scaleValue = (stepValue * index).round();
              return Text(
                scaleValue.toString(),
                style: AppTextStyles.small.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: context.rsF(mobile: 12),
                ),
              );
            }),
          ),
          ...List.generate(
            approvalByRole?.approvalTotals.length ?? 3,
            (index) {
              final approval = approvalByRole?.approvalTotals[index];
              return Column(
                children: [
                  _buildRoleProgressBar(
                    context,
                    role: approval?.role ?? 'Loading...',
                    value: approval?.total ?? 0,
                    maxValue: maxValue,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRoleProgressBar(
    BuildContext context, {
    required String role,
    required int value,
    required int maxValue,
  }) {
    final percentage = maxValue > 0 ? (value / maxValue).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.rsP(mobile: 2),
      children: [
        Text(
          role,
          style: AppTextStyles.body.copyWith(
              fontWeight: FontWeight.w800, fontSize: context.rsF(mobile: 14)),
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                height: context.rsH(mobile: 8),
                decoration: BoxDecoration(
                  color: AppColors.disabled.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: percentage,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            8.hGap,
            Text(
              value.toString(),
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ],
    );
  }
}
