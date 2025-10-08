import 'package:hk_circle/core/utils/currency_formatter.dart';
import 'package:hk_circle/core/utils/date_formatter.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/document_status_enum.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/invoice_detail_model.dart';
import 'package:hk_circle/modules/invoice_detail/domain/models/verification_model.dart';
import 'package:intl/intl.dart';

class DetailUiModel {
  final String projectName;
  final String companyName;
  final String bapNumber;
  final String amount;
  final String picProject;
  final DocumenCheck documentCheck;
  final String date;
  final bool canVerify;
  final String contractType;
  final String division;
  final List<DocumentUiModel> documents;
  final List<VerificationStepUiModel> verificationStatuses;
  final List<MilestoneUiModel> milestones;

  DetailUiModel({
    required this.projectName,
    required this.companyName,
    required this.bapNumber,
    required this.amount,
    required this.picProject,
    required this.documentCheck,
    required this.documents,
    required this.verificationStatuses,
    required this.milestones,
    required this.canVerify,
    required this.contractType,
    required this.division,
    this.date = '',
  });

  DetailUiModel copyWith({
    required DetailUiModel original,
    String? projectName,
    String? companyName,
    String? bapNumber,
    String? amount,
    String? picProject,
    DocumenCheck? documentCheck,
    List<DocumentUiModel>? documents,
    List<VerificationStepUiModel>? verificationStatuses,
    List<MilestoneUiModel>? milestones,
    bool? canVerify,
    String? date,
    String? contractType,
    String? division,
  }) {
    return DetailUiModel(
      projectName: projectName ?? original.projectName,
      companyName: companyName ?? original.companyName,
      bapNumber: bapNumber ?? original.bapNumber,
      amount: amount ?? original.amount,
      picProject: picProject ?? original.picProject,
      documentCheck: documentCheck ?? original.documentCheck,
      documents: documents ?? original.documents,
      verificationStatuses:
          verificationStatuses ?? original.verificationStatuses,
      milestones: milestones ?? original.milestones,
      canVerify: canVerify ?? original.canVerify,
      date: date ?? original.date,
      contractType: contractType ?? original.contractType,
      division: division ?? original.division,
    );
  }

  factory DetailUiModel.fromModel(
    InvoiceDetailModel invoice,
    List<DocumentModel> docs,
  ) {
    return DetailUiModel(
      projectName: invoice.projectName,
      companyName: invoice.companyName,
      bapNumber: invoice.bapNumber,
      contractType: invoice.contractType,
      division: invoice.division,
      date: DateFormat('dd MMMM yyyy').format(DateTime.now()),
      amount: CurrencyFormatter.formatRupiah(double.parse(invoice.amount)),
      picProject: invoice.picProject,
      canVerify: invoice.canVerify,
      documentCheck: DocumenCheck(
        notMarked: invoice.documentCheck.belumDitandai,
        valid: invoice.documentCheck.valid,
        invalid: invoice.documentCheck.tidakValid,
      ),
      milestones: invoice.milestones
          .map((milestone) => MilestoneUiModel(
              label: milestone.label,
              status: milestone.status,
              isCurrentPosition: milestone.posisiSaatIni))
          .toList(),
      documents: docs
          .map((doc) => DocumentUiModel(
                name: doc.title,
                status: doc.status,
                markedAt: doc.markedAt != null
                    ? DateFormatter.formatDate(doc.markedAt!)
                    : null,
                markedBy: doc.markedBy,
                url: doc.url,
              ))
          .toList(),
      verificationStatuses: invoice.verificationSteps
          .map((approval) => VerificationStepUiModel(
                status: approval.status,
                name: approval.step,
                label: approval.label,
                verificator: approval.verifiedBy ?? '-',
              ))
          .toList(),
    );
  }

  factory DetailUiModel.skeleton() {
    return DetailUiModel(
      projectName: '-',
      companyName: '-',
      bapNumber: '-',
      amount: '-',
      picProject: '-',
      canVerify: false,
      contractType: '-',
      division: '-',
      documentCheck: DocumenCheck(notMarked: 0, valid: 0, invalid: 0),
      documents: [
        DocumentUiModel(
          name: '-',
          status: DocumentStatus.notMarked,
          url: '',
        ),
      ],
      verificationStatuses: [
        VerificationStepUiModel(
          status: VerificationStatus.none,
          name: '-',
          label: '-',
          verificator: '-',
        ),
      ],
      milestones: [
        MilestoneUiModel(
          label: '-',
          status: '-',
          isCurrentPosition: false,
        ),
      ],
    );
  }
}

class DocumenCheck {
  final int notMarked;
  final int valid;
  final int invalid;

  DocumenCheck({
    required this.notMarked,
    required this.valid,
    required this.invalid,
  });

  factory DocumenCheck.skeleton() {
    return DocumenCheck(notMarked: 0, valid: 0, invalid: 0);
  }
}

class DocumentUiModel {
  final String name;
  final DocumentStatus status;
  final String? markedBy;
  final String? markedAt;
  final String url;

  DocumentUiModel({
    required this.name,
    required this.status,
    this.markedBy,
    this.markedAt,
    required this.url,
  });
}

class VerificationStepUiModel {
  final VerificationStatus status;
  final String name;
  final String label;
  final String verificator;

  VerificationStepUiModel({
    required this.status,
    required this.name,
    required this.label,
    required this.verificator,
  });
}
