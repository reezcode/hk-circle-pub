import 'package:hk_circle/modules/dashboard/data/entity/park_invoice_list_response.dart';

class ParkInvoiceListModel {
  final List<ParkInvoiceItemModel> data;
  final int total;
  final int totalPage;
  final bool success;

  const ParkInvoiceListModel({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.success,
  });

  static ParkInvoiceListModel fromEntity(ParkInvoiceListResponse? entity) {
    if (entity == null) {
      return const ParkInvoiceListModel(
        data: [],
        total: 0,
        totalPage: 0,
        success: false,
      );
    }

    final dataList =
        entity.data?.map(ParkInvoiceItemModel.fromEntity).toList() ?? [];

    return ParkInvoiceListModel(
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

class ParkInvoiceItemModel {
  final int id;
  final String jenisKontrak;
  final String divisiKode;
  final String namaDivisi;
  final String noSpk;
  final String noBap;
  final String namaPerusahaan;
  final String namaProyek;
  final double nilai;
  final String statusParkInvoice;
  final String labelParkInvoice;
  final List<MilestoneModel> milestones;
  final bool canVerify;

  const ParkInvoiceItemModel({
    required this.id,
    required this.jenisKontrak,
    required this.divisiKode,
    required this.namaDivisi,
    required this.noSpk,
    required this.noBap,
    required this.namaPerusahaan,
    required this.namaProyek,
    required this.nilai,
    required this.statusParkInvoice,
    required this.labelParkInvoice,
    required this.milestones,
    required this.canVerify,
  });

  static ParkInvoiceItemModel fromEntity(ParkInvoiceItemResponse? entity) {
    if (entity == null) {
      return const ParkInvoiceItemModel(
        id: 0,
        jenisKontrak: '',
        divisiKode: '',
        namaDivisi: '',
        noSpk: '',
        noBap: '',
        namaPerusahaan: '',
        namaProyek: '',
        nilai: 0.0,
        statusParkInvoice: '',
        labelParkInvoice: '',
        milestones: [],
        canVerify: false,
      );
    }

    final milestonesList =
        entity.milestones?.map(MilestoneModel.fromEntity).toList() ?? [];

    return ParkInvoiceItemModel(
      id: _parseToInt(entity.id),
      jenisKontrak: _parseToString(entity.jenisKontrak),
      divisiKode: _parseToString(entity.divisiKode),
      namaDivisi: _parseToString(entity.namaDivisi),
      noSpk: _parseToString(entity.noSpk),
      noBap: _parseToString(entity.noBap),
      namaPerusahaan: _parseToString(entity.namaPerusahaan),
      namaProyek: _parseToString(entity.namaProyek),
      nilai: _parseToDouble(entity.nilai),
      statusParkInvoice: _parseToString(entity.statusParkInvoice),
      labelParkInvoice: _parseToString(entity.labelParkInvoice),
      milestones: milestonesList,
      canVerify: _parseToBool(entity.canVerify),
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

class MilestoneModel {
  final String label;
  final String status;
  final bool posisiSaatIni;

  const MilestoneModel({
    required this.label,
    required this.status,
    required this.posisiSaatIni,
  });

  static MilestoneModel fromEntity(MilestoneResponse? entity) {
    if (entity == null) {
      return const MilestoneModel(
        label: '',
        status: '',
        posisiSaatIni: false,
      );
    }

    return MilestoneModel(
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
