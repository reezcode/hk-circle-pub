class ParkInvoiceListRequest {
  final int page;
  final int limit;
  final String? search;
  final String? divisiKode;
  final String? nomorProyek;
  final String? jenisKontrak;
  final String? status;

  const ParkInvoiceListRequest({
    this.page = 1,
    this.limit = 50,
    this.search,
    this.divisiKode,
    this.nomorProyek,
    this.jenisKontrak,
    this.status,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'page': page,
      'limit': limit,
    };

    if (search != null && search!.isNotEmpty) map['search'] = search;
    if (divisiKode != null && divisiKode!.isNotEmpty) {
      map['divisi_kode'] = divisiKode;
    }
    if (nomorProyek != null && nomorProyek!.isNotEmpty) {
      map['nomor_proyek'] = nomorProyek;
    }
    if (jenisKontrak != null && jenisKontrak!.isNotEmpty) {
      map['jenis_kontrak'] = jenisKontrak;
    }
    if (status != null && status!.isNotEmpty) map['status'] = status;

    return map;
  }

  ParkInvoiceListRequest copyWith({
    int? page,
    int? limit,
    String? search,
    String? divisiKode,
    String? nomorProyek,
    String? jenisKontrak,
    String? status,
  }) {
    return ParkInvoiceListRequest(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      search: search ?? this.search,
      divisiKode: divisiKode ?? this.divisiKode,
      nomorProyek: nomorProyek ?? this.nomorProyek,
      jenisKontrak: jenisKontrak ?? this.jenisKontrak,
      status: status ?? this.status,
    );
  }
}
