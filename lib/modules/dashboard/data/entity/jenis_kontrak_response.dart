class JenisKontrakModel {
  final int kode;
  final String label;

  JenisKontrakModel({
    required this.kode,
    required this.label,
  });

  factory JenisKontrakModel.fromJson(Map<String, dynamic> json) {
    return JenisKontrakModel(
      kode: json['kode'] ?? 0,
      label: json['label'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kode': kode,
      'label': label,
    };
  }
}

class JenisKontrakResponse {
  final List<JenisKontrakModel> data;

  JenisKontrakResponse({
    required this.data,
  });

  factory JenisKontrakResponse.fromJson(Map<String, dynamic> json) {
    return JenisKontrakResponse(
      data: (json['data'] as List?)
              ?.map((item) => JenisKontrakModel.fromJson(item))
              .toList() ??
          [],
    );
  }
}
