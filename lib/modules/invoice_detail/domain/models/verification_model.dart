import 'package:hk_circle/modules/invoice_detail/data/entities/invoice_detail_response.dart';

enum VerificationStatus {
  verified,
  pending,
  rejected,
  none,
}

class VerificationStepModel {
  final String step;
  final String label;
  final VerificationStatus status;
  final String? verifiedBy;
  final DateTime? verifiedDate;
  // final String? rejectedBy;
  // final DateTime? rejectedDate;
  // final String? rejectionReason;

  const VerificationStepModel({
    required this.step,
    required this.label,
    required this.status,
    this.verifiedBy,
    this.verifiedDate,
    // this.rejectedBy,
    // this.rejectedDate,
    // this.rejectionReason,
  });

  factory VerificationStepModel.fromEntity(Verification entity) {
    return VerificationStepModel(
      step: entity.step ?? '',
      label: entity.label ?? '',
      status: _mapStringToVerificationStatus(
          (entity.status ?? 'none').toString().toLowerCase()),
      verifiedBy: entity.verifikator,
      verifiedDate: DateTime.now(),
    );
  }

  static VerificationStatus _mapStringToVerificationStatus(String status) {
    switch (status) {
      case 'verified':
        return VerificationStatus.verified;
      case 'unverified':
        return VerificationStatus.pending;
      case 'rejected':
        return VerificationStatus.rejected;
      case 'none':
      default:
        return VerificationStatus.none;
    }
  }
}
