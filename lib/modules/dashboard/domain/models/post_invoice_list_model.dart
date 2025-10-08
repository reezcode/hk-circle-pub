import 'package:hk_circle/modules/dashboard/data/entity/post_invoice_list_response.dart';

class PostInvoiceListModel {
  final List<PostInvoiceItemModel> data;
  final int total;
  final int totalPage;
  final bool success;

  const PostInvoiceListModel({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.success,
  });

  static PostInvoiceListModel fromEntity(PostInvoiceListResponse? entity) {
    if (entity == null) {
      return const PostInvoiceListModel(
        data: [],
        total: 0,
        totalPage: 0,
        success: false,
      );
    }

    final dataList =
        entity.data?.map(PostInvoiceItemModel.fromEntity).toList() ?? [];

    return PostInvoiceListModel(
      data: dataList,
      total: _parseToInt(entity.total),
      totalPage: _parseToInt(entity.totalPage),
      success: _parseToBool(entity.success),
    );
  }

  static int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    if (value is double) return value.toInt();
    return 0;
  }

  static bool _parseToBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    if (value is int) return value != 0;
    return false;
  }
}

class PostInvoiceItemModel {
  final int id;
  final int statusInput;
  final String jenisKontrak;
  final String divisiUser;
  final String namaDivisi;
  final String? namaProyek;
  final String? divisiKode;
  final String noBap;
  final String namaPerusahaan;
  final int idPengendalianSubkon;
  final String statusPostInvoice;
  final String labelPostInvoice;
  final bool canVerify;
  final double nilai;
  final List<PostInvoiceMilestoneModel> milestones;

  const PostInvoiceItemModel({
    required this.id,
    required this.statusInput,
    required this.jenisKontrak,
    required this.divisiUser,
    required this.namaDivisi,
    this.namaProyek,
    this.divisiKode,
    required this.noBap,
    required this.namaPerusahaan,
    required this.idPengendalianSubkon,
    required this.statusPostInvoice,
    required this.labelPostInvoice,
    required this.canVerify,
    required this.nilai,
    required this.milestones,
  });

  static PostInvoiceItemModel fromEntity(PostInvoiceItemResponse? entity) {
    if (entity == null) {
      return const PostInvoiceItemModel(
        id: 0,
        statusInput: 0,
        jenisKontrak: '',
        divisiUser: '',
        namaDivisi: '',
        namaProyek: null,
        divisiKode: null,
        noBap: '',
        namaPerusahaan: '',
        idPengendalianSubkon: 0,
        statusPostInvoice: '',
        labelPostInvoice: '',
        canVerify: false,
        nilai: 0.0,
        milestones: [],
      );
    }

    final milestonesList =
        entity.milestones?.map(PostInvoiceMilestoneModel.fromEntity).toList() ??
            [];

    return PostInvoiceItemModel(
      id: _parseToInt(entity.id),
      statusInput: _parseToInt(entity.statusInput),
      jenisKontrak: _parseToString(entity.jenisKontrak),
      divisiUser: _parseToString(entity.divisiUser),
      namaDivisi: _parseToString(entity.namaDivisi),
      namaProyek:
          entity.namaProyek != null ? _parseToString(entity.namaProyek) : null,
      divisiKode:
          entity.divisiKode != null ? _parseToString(entity.divisiKode) : null,
      noBap: _parseToString(entity.noBap),
      namaPerusahaan: _parseToString(entity.namaPerusahaan),
      idPengendalianSubkon: _parseToInt(entity.idPengendalianSubkon),
      statusPostInvoice: _parseToString(entity.statusPostInvoice),
      labelPostInvoice: _parseToString(entity.labelPostInvoice),
      canVerify: _parseToBool(entity.canVerify),
      nilai: _parseToDouble(entity.nilai),
      milestones: milestonesList,
    );
  }

  static int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    if (value is double) return value.toInt();
    return 0;
  }

  static double _parseToDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  static String _parseToString(dynamic value) {
    if (value == null) return '-';
    if (value is String) return value;
    return value.toString();
  }

  static bool _parseToBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    if (value is int) return value != 0;
    return false;
  }
}

class PostInvoiceMilestoneModel {
  final String label;
  final String status;
  final bool posisiSaatIni;

  const PostInvoiceMilestoneModel({
    required this.label,
    required this.status,
    required this.posisiSaatIni,
  });

  static PostInvoiceMilestoneModel fromEntity(
      PostInvoiceMilestoneResponse? entity) {
    if (entity == null) {
      return const PostInvoiceMilestoneModel(
        label: '',
        status: '',
        posisiSaatIni: false,
      );
    }

    return PostInvoiceMilestoneModel(
      label: _parseToString(entity.label),
      status: _parseToString(entity.status),
      posisiSaatIni: _parseToBool(entity.posisiSaatIni),
    );
  }

  static String _parseToString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    return value.toString();
  }

  static bool _parseToBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    if (value is int) return value != 0;
    return false;
  }
}
