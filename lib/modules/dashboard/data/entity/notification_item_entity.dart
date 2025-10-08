class NotificationItemEntity {
  final String moduleName;
  final int id;
  final String noBap;
  final String? namaProyek;
  final String updatedAt;

  const NotificationItemEntity({
    required this.moduleName,
    required this.id,
    required this.noBap,
    this.namaProyek,
    required this.updatedAt,
  });

  factory NotificationItemEntity.fromJson(Map<String, dynamic> json) {
    return NotificationItemEntity(
      moduleName: json['module_name'] as String,
      id: json['id'] as int,
      noBap: json['no_bap'] as String,
      namaProyek: json['nama_proyek'] as String?,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'module_name': moduleName,
      'id': id,
      'no_bap': noBap,
      'nama_proyek': namaProyek,
      'updated_at': updatedAt,
    };
  }
}
