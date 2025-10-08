import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/core/utils/text.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/approval/domain/models/approval_model.dart';
import 'package:hk_circle/modules/dashboard/view/components/invoice_status_stepper.dart';
import 'package:hk_circle/modules/invoice_detail/view/bloc/invoice_detail_bloc.dart';
import 'package:hk_circle/modules/invoice_detail/view/components/document_check_section.dart';
import 'package:hk_circle/modules/invoice_detail/view/components/document_list_section.dart';
import 'package:hk_circle/modules/invoice_detail/view/components/project_info_section.dart';
import 'package:hk_circle/modules/invoice_detail/view/components/timeline_activity_bottom_sheet.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class InvoiceDetailPage extends StatefulWidget {
  final String projectId;
  final String invType;
  final String docType;
  const InvoiceDetailPage(
      {super.key,
      required this.projectId,
      required this.invType,
      required this.docType});

  @override
  State<InvoiceDetailPage> createState() => _InvoiceDetailPageState();
}

class _InvoiceDetailPageState extends State<InvoiceDetailPage>
    with DiCore, DiMixin {
  @override
  void initState() {
    super.initState();
    invoiceDetailBloc.add(
      InvoiceDetailInitialized(
          projectId: widget.projectId, type: widget.docType),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: false,
        title: Text(
          'Detail ${widget.docType.toCapitalized()} Invoice',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<InvoiceDetailBloc, InvoiceDetailState>(
        bloc: invoiceDetailBloc,
        builder: (context, state) {
          if (state is InvoiceDetailStateError && state.projectDetail == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: context.rsF(mobile: 64),
                    color: AppColors.error,
                  ),
                  16.vGap,
                  Text(
                    'Error loading data',
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  8.vGap,
                  Text(
                    state.error,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  24.vGap,
                  ElevatedButton(
                    onPressed: () {
                      invoiceDetailBloc.add(
                        InvoiceDetailInitialized(
                            projectId: widget.projectId, type: widget.docType),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final projectDetail = state.projectDetail;

          return Skeletonizer(
            enabled: projectDetail == null,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(context.rsP(mobile: 16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InvoiceStatusStepper(
                        milestones: projectDetail?.milestones ?? [],
                      ),
                      GestureDetector(
                        onTap: () => _showTimelineActivity(),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: context.rsP(mobile: 8),
                              vertical: context.rsP(mobile: 6)),
                          decoration: BoxDecoration(
                            color: AppColors.error.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.error),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Remix.history_line,
                                color: AppColors.error,
                                size: context.rsF(mobile: 16),
                              ),
                              4.hGap,
                              Text(
                                'Aktivitas',
                                style: AppTextStyles.small.copyWith(
                                  fontSize: context.rsF(mobile: 10),
                                  color: AppColors.error,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  16.vGap,
                  ProjectInfoSection(
                      projectDetail: projectDetail ?? DetailUiModel.skeleton()),
                  24.vGap,
                  DocumentCheckSection(
                    documentCheck:
                        projectDetail?.documentCheck ?? DocumenCheck.skeleton(),
                  ),
                  24.vGap,
                  DocumentListSection(
                    documents: projectDetail?.documents ?? [],
                    projectId: widget.projectId,
                    type: widget.docType,
                    verificationSteps:
                        projectDetail?.verificationStatuses ?? [],
                  ),
                  100.vGap,
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocConsumer<InvoiceDetailBloc, InvoiceDetailState>(
        listener: (context, state) {
          if (state is InvoiceLogStateLoaded) {
            TimelineActivityBottomSheet.show(
              context,
              logData: state.logData,
            );
          } else if (state is InvoiceLogStateError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error loading activity: ${state.error}'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        bloc: invoiceDetailBloc,
        builder: (context, state) {
          final projectDetail = state.projectDetail;

          if (projectDetail == null || !projectDetail.canVerify) {
            return const SizedBox.shrink();
          }

          return Container(
            padding: EdgeInsets.all(context.rsP(mobile: 16)),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: AppColors.disabled.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: state is InvoiceDetailStateLoading
                        ? null
                        : () {
                            _navigateToApproval(
                                ApprovalAction.reject, projectDetail);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                      foregroundColor: AppColors.onPrimary,
                      padding: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 16)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.close,
                          size: context.rsF(mobile: 20),
                        ),
                        8.hGap,
                        Text(
                          'Reject',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                16.hGap,
                Expanded(
                  child: ElevatedButton(
                    onPressed: state is InvoiceDetailStateLoading
                        ? null
                        : () {
                            _navigateToApproval(
                                ApprovalAction.verify, projectDetail);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: AppColors.onPrimary,
                      padding: EdgeInsets.symmetric(
                          vertical: context.rsP(mobile: 16)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check,
                          size: context.rsF(mobile: 20),
                        ),
                        8.hGap,
                        Text(
                          'Verify',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _navigateToApproval(ApprovalAction action, DetailUiModel projectDetail) {
    routerService.push(ApprovalRoute(
        docType: widget.docType,
        invType: widget.invType,
        projectId: widget.projectId,
        bapNumber: projectDetail.bapNumber,
        projectName: projectDetail.projectName,
        companyName: projectDetail.companyName,
        date: projectDetail.date,
        action: action,
        belumDitandai: projectDetail.documentCheck.notMarked,
        valid: projectDetail.documentCheck.valid,
        tidakValid: projectDetail.documentCheck.invalid));
  }

  void _showTimelineActivity() {
    invoiceDetailBloc.add(
      InvoiceLogRequested(
        projectId: widget.projectId,
        type: widget.docType,
      ),
    );
  }
}
