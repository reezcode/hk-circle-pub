class DivisiModel {
  final String divisiKode;
  final String divisiName;
  final String divisiAlamat;

  DivisiModel({
    required this.divisiKode,
    required this.divisiName,
    required this.divisiAlamat,
  });

  factory DivisiModel.fromJson(Map<String, dynamic> json) {
    return DivisiModel(
      divisiKode: json['divisi_kode'] ?? '',
      divisiName: json['divisi_name'] ?? '',
      divisiAlamat: json['divisi_alamat'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'divisi_kode': divisiKode,
      'divisi_name': divisiName,
      'divisi_alamat': divisiAlamat,
    };
  }
}

class DivisiResponse {
  final List<DivisiModel> data;
  final int total;
  final int totalPage;
  final bool success;

  DivisiResponse({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.success,
  });

  factory DivisiResponse.fromJson(Map<String, dynamic> json) {
    return DivisiResponse(
      data: (json['data'] as List?)
              ?.map((item) => DivisiModel.fromJson(item))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      totalPage: json['totalPage'] ?? 0,
      success: json['success'] ?? false,
    );
  }
}
