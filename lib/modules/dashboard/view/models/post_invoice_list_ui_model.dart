import 'package:hk_circle/core/utils/currency_formatter.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_list_model.dart';
import 'package:hk_circle/modules/dashboard/domain/models/post_invoice_summary_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';

class PostInvoiceListUiModel {
  final List<PostInvoiceItemUiModel> data;
  final int total;
  final int totalPage;
  final bool hasMoreData;

  const PostInvoiceListUiModel({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.hasMoreData,
  });

  static PostInvoiceListUiModel fromModel(
      PostInvoiceListModel model, int currentPage) {
    return PostInvoiceListUiModel(
      data: model.data.map(PostInvoiceItemUiModel.fromModel).toList(),
      total: model.total,
      totalPage: model.totalPage,
      hasMoreData: currentPage < model.totalPage,
    );
  }

  static PostInvoiceListUiModel skeleton() {
    return PostInvoiceListUiModel(
      data: List.generate(5, (index) => PostInvoiceItemUiModel.skeleton()),
      total: 0,
      totalPage: 1,
      hasMoreData: false,
    );
  }

  PostInvoiceListUiModel copyWith({
    List<PostInvoiceItemUiModel>? data,
    int? total,
    int? totalPage,
    bool? hasMoreData,
  }) {
    return PostInvoiceListUiModel(
      data: data ?? this.data,
      total: total ?? this.total,
      totalPage: totalPage ?? this.totalPage,
      hasMoreData: hasMoreData ?? this.hasMoreData,
    );
  }
}

class PostInvoiceItemUiModel {
  final int id;
  final String projectName;
  final String nilai;
  final String noBap;
  final String divisiKode;
  final String namaDivisi;
  final String namaPerusahaan;
  final String jenisKontrak;
  final String statusPostInvoice;
  final String labelPostInvoice;
  final List<MilestoneUiModel> milestones;
  final bool canVerify;

  const PostInvoiceItemUiModel({
    required this.id,
    required this.projectName,
    required this.nilai,
    required this.noBap,
    required this.divisiKode,
    required this.namaDivisi,
    required this.namaPerusahaan,
    required this.jenisKontrak,
    required this.statusPostInvoice,
    required this.labelPostInvoice,
    required this.milestones,
    required this.canVerify,
  });

  static PostInvoiceItemUiModel fromModel(PostInvoiceItemModel model) {
    return PostInvoiceItemUiModel(
      id: model.id,
      projectName: model.namaProyek ?? '-',
      nilai: CurrencyFormatter.formatRupiah(model.nilai),
      noBap: model.noBap,
      divisiKode: model.divisiKode ?? '-',
      namaDivisi: model.namaDivisi,
      namaPerusahaan: model.namaPerusahaan,
      jenisKontrak: model.jenisKontrak,
      statusPostInvoice: model.statusPostInvoice,
      labelPostInvoice: model.labelPostInvoice,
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

  static PostInvoiceItemUiModel skeleton() {
    return PostInvoiceItemUiModel(
      id: 0,
      projectName: '',
      nilai: '',
      noBap: '',
      divisiKode: '',
      namaDivisi: '',
      namaPerusahaan: '',
      jenisKontrak: '',
      statusPostInvoice: '',
      labelPostInvoice: '',
      milestones: List.generate(4, (index) => MilestoneUiModel.skeleton()),
      canVerify: false,
    );
  }
}

class PostInvoiceSummaryUiModel {
  final String totalCount;
  final String inProgressCount;
  final String completedCount;

  const PostInvoiceSummaryUiModel({
    required this.totalCount,
    required this.inProgressCount,
    required this.completedCount,
  });

  static PostInvoiceSummaryUiModel fromModel(PostInvoiceSummaryModel model) {
    return PostInvoiceSummaryUiModel(
      totalCount: model.total.toString(),
      inProgressCount: model.uncompleted.toString(),
      completedCount: model.completed.toString(),
    );
  }

  static PostInvoiceSummaryUiModel skeleton() {
    return const PostInvoiceSummaryUiModel(
      totalCount: '0',
      inProgressCount: '0',
      completedCount: '0',
    );
  }
}
