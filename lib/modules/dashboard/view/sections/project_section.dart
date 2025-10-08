import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/design/components/skeleton_warp.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/dashboard_bloc.dart';
import 'package:hk_circle/modules/dashboard/view/components/project_list.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_project_ui_model.dart';

class ProjectSection extends StatefulWidget {
  const ProjectSection({super.key});

  @override
  State<ProjectSection> createState() => _ProjectSectionState();
}

class _ProjectSectionState extends State<ProjectSection> with DiCore, DiMixin {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      bloc: dashboardBloc,
      builder: (context, state) => SingleChildScrollView(
        child: Column(
          children: [
            SkeletonWarp(
                errorWhen: state is DashboardError,
                isLoading: state.recapInvoiceProject == null,
                errorMessage: (state is DashboardError) ? state.error : '',
                onRetry: () {
                  dashboardBloc.add(DashboardGetRecapInvoiceProject());
                },
                child: ProjectList(
                    projects: state.recapInvoiceProject ??
                        RecapInvoiceProjectUiModel.skeleton()))
          ],
        ),
      ),
    );
  }
}
