class PostInvoiceListRequest {
  final int page;
  final int limit;
  final String? status;
  final String? search;
  final String? divisiKode;
  final String? noSpk;

  const PostInvoiceListRequest({
    this.page = 1,
    this.limit = 50,
    this.search,
    this.divisiKode,
    this.noSpk,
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
    if (noSpk != null && noSpk!.isNotEmpty) {
      map['no_spk'] = noSpk;
    }

    if (status != null && status!.isNotEmpty) map['status'] = status;

    return map;
  }

  PostInvoiceListRequest copyWith({
    int? page,
    int? limit,
    String? search,
    String? divisiKode,
    String? noSpk,
    String? status,
  }) {
    return PostInvoiceListRequest(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      search: search ?? this.search,
      divisiKode: divisiKode ?? this.divisiKode,
      noSpk: noSpk ?? this.noSpk,
      status: status ?? this.status,
    );
  }
}
