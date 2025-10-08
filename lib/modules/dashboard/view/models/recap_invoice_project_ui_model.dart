import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_project_model.dart';

class RecapInvoiceProjectUiModel {
  final int totalInvoices;
  final List<ProjectUiModel> projects;

  RecapInvoiceProjectUiModel({
    required this.totalInvoices,
    required this.projects,
  });

  factory RecapInvoiceProjectUiModel.fromModel(RecapInvoiceProjectModel model) {
    return RecapInvoiceProjectUiModel(
      totalInvoices: model.totalProjects,
      projects: model.projects
          .map<ProjectUiModel>((item) => ProjectUiModel(
                no: item.no,
                projectName: item.projectName,
                address: item.address,
                totalParkInvoice: item.totalParkInvoice,
                totalPostInvoice: item.totalPostInvoice,
              ))
          .toList(),
    );
  }

  factory RecapInvoiceProjectUiModel.skeleton() {
    return RecapInvoiceProjectUiModel(
      totalInvoices: 0,
      projects: [
        ProjectUiModel(
          no: '-',
          projectName: 'Loading...',
          address: 'Loading...',
          totalParkInvoice: 0,
          totalPostInvoice: 0,
        ),
      ],
    );
  }
}

class ProjectUiModel {
  final String no;
  final String projectName;
  final String address;
  final int totalParkInvoice;
  final int totalPostInvoice;

  ProjectUiModel({
    required this.no,
    required this.projectName,
    required this.address,
    required this.totalParkInvoice,
    required this.totalPostInvoice,
  });
}
