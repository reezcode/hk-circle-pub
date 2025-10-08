import 'package:intl/intl.dart';

import '../../data/entity/notification_item_entity.dart';

enum DocumentType {
  park('park'),
  post('post');

  const DocumentType(this.value);
  final String value;

  static DocumentType fromString(String value) {
    return DocumentType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => DocumentType.park,
    );
  }
}

enum InvoiceType {
  bujk('bujk'),
  kp('kp'),
  bujt('bujt');

  const InvoiceType(this.value);
  final String value;

  static InvoiceType fromString(String value) {
    return InvoiceType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => InvoiceType.bujk,
    );
  }
}

enum NotificationModuleType {
  parkInvoiceBujk('park-invoice-bujk'),
  parkInvoiceKp('park-invoice-kp'),
  parkInvoiceBujt('park-invoice-bujt'),
  postInvoice('post-invoice');

  const NotificationModuleType(this.value);
  final String value;

  static NotificationModuleType fromString(String value) {
    return NotificationModuleType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => NotificationModuleType.parkInvoiceBujk,
    );
  }
}

class NotificationModel {
  final NotificationModuleType moduleType;
  final DocumentType documentType;
  final InvoiceType? invoiceType;
  final int id;
  final String noBap;
  final String? namaProyek;
  final DateTime updatedAt;

  const NotificationModel({
    required this.moduleType,
    required this.documentType,
    this.invoiceType,
    required this.id,
    required this.noBap,
    this.namaProyek,
    required this.updatedAt,
  });

  factory NotificationModel.fromEntity(NotificationItemEntity entity) {
    final moduleType = NotificationModuleType.fromString(entity.moduleName);

    // Parse document type and invoice type from module name
    DocumentType documentType;
    InvoiceType? invoiceType;

    if (entity.moduleName.startsWith('park-invoice')) {
      documentType = DocumentType.park;
      if (entity.moduleName == 'park-invoice-bujk') {
        invoiceType = InvoiceType.bujk;
      } else if (entity.moduleName == 'park-invoice-kp') {
        invoiceType = InvoiceType.kp;
      } else if (entity.moduleName == 'park-invoice-bujt') {
        invoiceType = InvoiceType.bujt;
      }
    } else if (entity.moduleName == 'post-invoice') {
      documentType = DocumentType.post;
      invoiceType = null; // post-invoice doesn't have sub-types
    } else {
      documentType = DocumentType.park;
      invoiceType = InvoiceType.bujk; // default fallback
    }

    return NotificationModel(
      moduleType: moduleType,
      documentType: documentType,
      invoiceType: invoiceType,
      id: entity.id,
      noBap: entity.noBap,
      namaProyek: entity.namaProyek,
      updatedAt: DateTime.parse(entity.updatedAt),
    );
  }

  // Helper getters for UI
  String get title {
    final invoiceTypeText = invoiceType?.value.toUpperCase() ?? '';

    if (documentType == DocumentType.post) {
      return 'Post Invoice dengan nomor BAP $noBap';
    } else {
      return 'Park Invoice $invoiceTypeText dengan nomor BAP $noBap';
    }
  }

  String get projectName => namaProyek ?? 'Proyek tidak tersedia';

  String get subtitle => 'perlu diverifikasi';

  String get formattedDate {
    return DateFormat('d MMM yy').format(updatedAt);
  }

  String get formattedTime {
    return DateFormat('HH:mm').format(updatedAt);
  }

  bool get isParkInvoice => documentType == DocumentType.park;
  bool get isPostInvoice => documentType == DocumentType.post;

  // Invoice type helpers
  bool get isBujk => invoiceType == InvoiceType.bujk;
  bool get isKp => invoiceType == InvoiceType.kp;
  bool get isBujt => invoiceType == InvoiceType.bujt;

  // Navigation helper - determines which detail page to navigate to
  String get routePath {
    if (documentType == DocumentType.post) {
      return '/invoice-detail/$id'; // post invoice detail route
    } else {
      // park invoice detail route with invoice type
      final typeParam = invoiceType?.value ?? 'bujk';
      return '/park-invoice-detail/$id?type=$typeParam';
    }
  }
}
