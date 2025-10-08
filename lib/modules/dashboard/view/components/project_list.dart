import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/search_filter_bar.dart';
import 'package:hk_circle/design/ui_kit.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_state.dart';
import 'package:hk_circle/modules/dashboard/view/components/project_division_filter_bottom_sheet.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_project_ui_model.dart';

class ProjectList extends StatefulWidget {
  final RecapInvoiceProjectUiModel projects;
  final bool isBordered;
  const ProjectList(
      {super.key, required this.projects, this.isBordered = false});

  @override
  State<ProjectList> createState() => _ProjectListState();
}

class _ProjectListState extends State<ProjectList> with DiCore, DiMixin {
  final TextEditingController _searchController = TextEditingController();

  void _showDivisionFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProjectDivisionFilterBottomSheet(
        onApplyFilter: ({String? divisiKode, String? divisiName}) {
          // Trigger project data refresh with division filter
          dashboardBloc.add(DashboardGetRecapInvoiceProject(
            searchQuery: _searchController.text.isNotEmpty
                ? _searchController.text
                : null,
            division: divisiKode,
          ));
        },
        onClearFilter: () {
          // Refresh without division filter
          dashboardBloc.add(DashboardGetRecapInvoiceProject(
            searchQuery: _searchController.text.isNotEmpty
                ? _searchController.text
                : null,
          ));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      bloc: filterBloc,
      builder: (context, filterState) {
        return Container(
          padding: EdgeInsets.all(context.rsP(mobile: 16)),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: widget.isBordered
                ? Border.all(color: AppColors.disabled.withValues(alpha: 0.3))
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchFilterBar(
                controller: _searchController,
                onSearchChanged: (p0) {
                  dashboardBloc.add(DashboardGetRecapInvoiceProject(
                    searchQuery: p0,
                    division: filterState.selectedDivisiKode,
                  ));
                },
                onFilterPressed: _showDivisionFilter,
                hasActiveFilters: filterState.selectedDivisiKode != null,
              ),
              20.vGap,
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: widget.projects.totalInvoices,
                separatorBuilder: (context, index) =>
                    SizedBox(height: context.rsH(mobile: 16)),
                itemBuilder: (context, index) {
                  final project = widget.projects.projects[index];
                  return Container(
                    padding: EdgeInsets.all(context.rsP(mobile: 16)),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.disabled.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: context.rsH(mobile: 8),
                      children: [
                        Text(
                          project.projectName,
                          style: AppTextStyles.body.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          project.address,
                          style: AppTextStyles.small.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Row(
                          spacing: context.rsW(mobile: 12),
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.rsP(mobile: 8),
                                  vertical: context.rsP(mobile: 8),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.error.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: context.rsW(mobile: 8),
                                  children: [
                                    Text(
                                      '${project.totalParkInvoice}',
                                      style: AppTextStyles.title.copyWith(
                                        color: AppColors.error,
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.rsF(mobile: 16),
                                      ),
                                    ),
                                    Text(
                                      'Park Invoice',
                                      style: AppTextStyles.small.copyWith(
                                        color: AppColors.error,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.rsP(mobile: 8),
                                  vertical: context.rsP(mobile: 8),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.info.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: context.rsW(mobile: 8),
                                  children: [
                                    Text(
                                      '${project.totalPostInvoice}',
                                      style: AppTextStyles.title.copyWith(
                                        color: AppColors.info,
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.rsF(mobile: 16),
                                      ),
                                    ),
                                    Text(
                                      'Post Invoice',
                                      style: AppTextStyles.small.copyWith(
                                        color: AppColors.info,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
