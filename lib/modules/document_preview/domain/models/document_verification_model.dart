enum DocumentVerificationStatus {
  valid,
  invalid,
  pending;

  static DocumentVerificationStatus fromInt(int status) {
    switch (status) {
      case 1:
        return DocumentVerificationStatus.valid;
      case 2:
        return DocumentVerificationStatus.invalid;
      default:
        return DocumentVerificationStatus.pending;
    }
  }

  int toInt() {
    switch (this) {
      case DocumentVerificationStatus.valid:
        return 1;
      case DocumentVerificationStatus.invalid:
        return 2;
      case DocumentVerificationStatus.pending:
        return 0;
    }
  }

  String get displayName {
    switch (this) {
      case DocumentVerificationStatus.valid:
        return 'Valid';
      case DocumentVerificationStatus.invalid:
        return 'Invalid';
      case DocumentVerificationStatus.pending:
        return 'Pending';
    }
  }
}

class DocumentVerificationModel {
  final String documentId;
  final String documentTitle;
  final DocumentVerificationStatus status;
  final String? verifiedBy;
  final String? verifiedAt;
  final String? message;

  const DocumentVerificationModel({
    required this.documentId,
    required this.documentTitle,
    required this.status,
    this.verifiedBy,
    this.verifiedAt,
    this.message,
  });

  DocumentVerificationModel copyWith({
    String? documentId,
    String? documentTitle,
    DocumentVerificationStatus? status,
    String? verifiedBy,
    String? verifiedAt,
    String? message,
  }) {
    return DocumentVerificationModel(
      documentId: documentId ?? this.documentId,
      documentTitle: documentTitle ?? this.documentTitle,
      status: status ?? this.status,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      message: message ?? this.message,
    );
  }

  bool get hasStatus => status != DocumentVerificationStatus.pending;

  bool get isValid => status == DocumentVerificationStatus.valid;

  bool get isInvalid => status == DocumentVerificationStatus.invalid;
}
