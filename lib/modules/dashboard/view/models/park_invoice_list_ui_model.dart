import 'package:hk_circle/core/utils/currency_formatter.dart';
import 'package:hk_circle/modules/dashboard/domain/models/park_invoice_list_model.dart';

class ParkInvoiceListUiModel {
  final List<ParkInvoiceItemUiModel> data;
  final int total;
  final int totalPage;
  final bool hasMoreData;

  const ParkInvoiceListUiModel({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.hasMoreData,
  });

  static ParkInvoiceListUiModel fromModel(
      ParkInvoiceListModel model, int currentPage) {
    return ParkInvoiceListUiModel(
      data: model.data.map(ParkInvoiceItemUiModel.fromModel).toList(),
      total: model.total,
      totalPage: model.totalPage,
      hasMoreData: currentPage < model.totalPage,
    );
  }

  static ParkInvoiceListUiModel skeleton() {
    return ParkInvoiceListUiModel(
      data: List.generate(5, (index) => ParkInvoiceItemUiModel.skeleton()),
      total: 0,
      totalPage: 1,
      hasMoreData: false,
    );
  }

  ParkInvoiceListUiModel copyWith({
    List<ParkInvoiceItemUiModel>? data,
    int? total,
    int? totalPage,
    bool? hasMoreData,
  }) {
    return ParkInvoiceListUiModel(
      data: data ?? this.data,
      total: total ?? this.total,
      totalPage: totalPage ?? this.totalPage,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }
}

class ParkInvoiceItemUiModel {
  final int id;
  final String projectName;
  final String nilai;
  final String noBap;
  final String divisiKode;
  final String namaDivisi;
  final String namaPerusahaan;
  final String jenisKontrak;

  final List<MilestoneUiModel> milestones;
  final bool canVerify;

  const ParkInvoiceItemUiModel({
    required this.id,
    required this.projectName,
    required this.nilai,
    required this.noBap,
    required this.divisiKode,
    required this.namaDivisi,
    required this.namaPerusahaan,
    required this.jenisKontrak,
    required this.milestones,
    required this.canVerify,
  });

  static ParkInvoiceItemUiModel fromModel(ParkInvoiceItemModel model) {
    return ParkInvoiceItemUiModel(
      id: model.id,
      projectName: model.namaProyek,
      nilai: CurrencyFormatter.formatRupiah(model.nilai),
      noBap: model.noBap,
      divisiKode: model.divisiKode,
      namaDivisi: model.namaDivisi,
      namaPerusahaan: model.namaPerusahaan,
      jenisKontrak: model.jenisKontrak,
      milestones: model.milestones
          .map((milestone) => MilestoneUiModel(
                label: milestone.label,
                status: milestone.status,
                isCurrentPosition: milestone.posisiSaatIni,
              ))
          .toList(),
      canVerify: model.canVerify,
    );
  }

  static ParkInvoiceItemUiModel skeleton() {
    return ParkInvoiceItemUiModel(
      id: 0,
      projectName: '',
      nilai: '',
      noBap: '',
      divisiKode: '',
      namaDivisi: '',
      namaPerusahaan: '',
      jenisKontrak: '',
      milestones: List.generate(4, (index) => MilestoneUiModel.skeleton()),
      canVerify: false,
    );
  }
}

class MilestoneUiModel {
  final String label;
  final String status;
  final bool isCurrentPosition;

  const MilestoneUiModel({
    required this.label,
    required this.status,
    required this.isCurrentPosition,
  });

  static MilestoneUiModel fromModel(MilestoneModel model) {
    return MilestoneUiModel(
      label: model.label,
      status: model.status.isEmpty ? 'PENDING' : model.status,
      isCurrentPosition: model.posisiSaatIni,
    );
  }

  static MilestoneUiModel skeleton() {
    return const MilestoneUiModel(
      label: '',
      status: 'PENDING',
      isCurrentPosition: false,
    );
  }
}
