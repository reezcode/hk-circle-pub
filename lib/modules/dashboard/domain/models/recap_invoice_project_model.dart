import 'package:hk_circle/modules/dashboard/data/entity/recap_invoice_project_response.dart';

class RecapInvoiceProjectModel {
  final int totalProjects;
  final List<ProjectModel> projects;

  RecapInvoiceProjectModel({
    required this.totalProjects,
    required this.projects,
  });

  factory RecapInvoiceProjectModel.fromEntity(
      RecapInvoiceProjectResponse entity) {
    final data = entity.data ?? [];
    return RecapInvoiceProjectModel(
      totalProjects: entity.data?.length ?? 0,
      projects: data
          .map<ProjectModel>((item) => ProjectModel(
                no: item.nomorProyek ?? '',
                projectName: item.namaProyek ?? '',
                address: item.alamat ?? '',
                totalParkInvoice: (item.totalParkInvoice is int)
                    ? item.totalParkInvoice as int
                    : int.tryParse(item.totalParkInvoice.toString()) ?? 0,
                totalPostInvoice: (item.totalPostInvoice is int)
                    ? item.totalPostInvoice as int
                    : int.tryParse(item.totalPostInvoice.toString()) ?? 0,
              ))
          .toList(),
    );
  }
}

class ProjectModel {
  final String no;
  final String projectName;
  final String address;
  final int totalParkInvoice;
  final int totalPostInvoice;

  ProjectModel({
    required this.no,
    required this.projectName,
    required this.address,
    required this.totalParkInvoice,
    required this.totalPostInvoice,
  });
}
