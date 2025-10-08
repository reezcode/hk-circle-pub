class VerifyDocumentRequest {
  final int id;
  final String nama;
  final int statusValid;

  const VerifyDocumentRequest({
    required this.id,
    required this.nama,
    required this.statusValid,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'status_valid': statusValid,
    };
  }
}
