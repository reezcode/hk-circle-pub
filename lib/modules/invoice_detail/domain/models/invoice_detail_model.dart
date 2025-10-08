import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_list_model.dart';
import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_detail_response.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/verification_model.dart';

class InvoiceDetailModel {
  final String projectName;
  final String companyName;
  final String bapNumber;
  final String amount;
  final String picProject;
  final bool canVerify;
  final String contractType;
  final String division;
  final DocumentCheckResultModel documentCheck;
  final List<MilestoneModel> milestones;
  final List<VerificationStepModel> verificationSteps;

  const InvoiceDetailModel({
    required this.projectName,
    required this.companyName,
    required this.bapNumber,
    required this.amount,
    required this.picProject,
    required this.documentCheck,
    required this.milestones,
    required this.verificationSteps,
    required this.canVerify,
    required this.contractType,
    required this.division,
  });

  factory InvoiceDetailModel.fromEntity(InvoiceDetailResponse entity) {
    return InvoiceDetailModel(
      projectName: entity.data?.namaProyek ?? '',
      companyName: entity.data?.namaPerusahaan ?? '',
      bapNumber: entity.data?.noBap ?? '',
      amount: entity.data?.nilai.toString() ?? '0',
      picProject: entity.data?.namaPerusahaan ?? '',
      canVerify: entity.data?.canVerify ?? false,
      contractType: entity.data?.jenisKontrak ?? '',
      division: entity.data?.namaDivisi ?? '',
      documentCheck: entity.data?.documentRecap != null
          ? DocumentCheckResultModel.fromEntity(entity.data!.documentRecap!)
          : DocumentCheckResultModel.empty(),
      milestones: entity.data?.milestones
              ?.map((milestone) => MilestoneModel.fromEntity(milestone))
              .toList() ??
          [],
      verificationSteps: entity.data?.verifications
              ?.map((step) => VerificationStepModel.fromEntity(step))
              .toList() ??
          [],
    );
  }
}

class DocumentCheckResultModel {
  final int belumDitandai;
  final int valid;
  final int tidakValid;

  const DocumentCheckResultModel({
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
  });

  factory DocumentCheckResultModel.fromEntity(DocumentRecap entity) {
    return DocumentCheckResultModel(
      belumDitandai: entity.unmarked ?? 0,
      valid: entity.valid ?? 0,
      tidakValid: entity.notValid ?? 0,
    );
  }

  factory DocumentCheckResultModel.empty() {
    return const DocumentCheckResultModel(
      belumDitandai: 0,
      valid: 0,
      tidakValid: 0,
    );
  }
}
