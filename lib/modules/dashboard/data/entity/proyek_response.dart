class ProyekModel {
  final String nomorProyek;
  final String proyek;
  final String divisiKode;

  ProyekModel({
    required this.nomorProyek,
    required this.proyek,
    required this.divisiKode,
  });

  factory ProyekModel.fromJson(Map<String, dynamic> json) {
    return ProyekModel(
      nomorProyek: json['nomor_proyek'] ?? '',
      proyek: json['proyek'] ?? '',
      divisiKode: json['divisi_kode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomor_proyek': nomorProyek,
      'proyek': proyek,
      'divisi_kode': divisiKode,
    };
  }
}

class ProyekResponse {
  final List<ProyekModel> data;
  final int total;
  final int totalPage;
  final bool success;

  ProyekResponse({
    required this.data,
    required this.total,
    required this.totalPage,
    required this.success,
  });

  factory ProyekResponse.fromJson(Map<String, dynamic> json) {
    return ProyekResponse(
      data: (json['data'] as List?)
              ?.map((item) => ProyekModel.fromJson(item))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      totalPage: json['totalPage'] ?? 0,
      success: json['success'] ?? false,
    );
  }
}
