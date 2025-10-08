part of 'approval_bloc.dart';

abstract class ApprovalState {
  final String projectId;
  final String documentId;
  final ApprovalAction action;
  final String notes;
  final String password;
  final String otpCode;
  final int belumDitandai;
  final int valid;
  final int tidakValid;
  final ApprovalResponseData? approvalData;
  final OtpData? otpData;

  const ApprovalState({
    required this.projectId,
    required this.documentId,
    required this.action,
    this.notes = '',
    this.password = '',
    this.otpCode = '',
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    this.approvalData,
    this.otpData,
  });
}

class ApprovalInitial extends ApprovalState {
  const ApprovalInitial({
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    super.approvalData,
    super.otpData,
  });
}

class ApprovalLoading extends ApprovalState {
  const ApprovalLoading({
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    super.approvalData,
    super.otpData,
  });
}

class ApprovalFormUpdated extends ApprovalState {
  const ApprovalFormUpdated({
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    super.approvalData,
    super.otpData,
  });
}

class ApprovalError extends ApprovalState {
  final String error;

  const ApprovalError({
    required this.error,
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    super.approvalData,
    super.otpData,
  });
}

class ApprovalPasswordInvalid extends ApprovalState {
  const ApprovalPasswordInvalid({
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    super.approvalData,
    super.otpData,
  });
}

// New OTP Flow States
class ApprovalPasswordValidatedWithOtpData extends ApprovalState {
  final String message;
  final bool needOtp;

  const ApprovalPasswordValidatedWithOtpData({
    required this.message,
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    super.otpCode,
    required super.belumDitandai,
    required this.needOtp,
    required super.valid,
    required super.tidakValid,
    required super.approvalData,
    required super.otpData,
  });
}

class ApprovalOtpVerificationLoading extends ApprovalState {
  const ApprovalOtpVerificationLoading({
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    required super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    required super.approvalData,
    required super.otpData,
  });
}

class ApprovalOtpVerificationSuccess extends ApprovalState {
  final String message;

  const ApprovalOtpVerificationSuccess({
    required this.message,
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    required super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    required super.approvalData,
    required super.otpData,
  });
}

class ApprovalOtpResendSuccess extends ApprovalState {
  final String message;

  const ApprovalOtpResendSuccess({
    required this.message,
    required super.projectId,
    required super.documentId,
    required super.action,
    required super.notes,
    required super.password,
    required super.otpCode,
    required super.belumDitandai,
    required super.valid,
    required super.tidakValid,
    required super.approvalData,
    required super.otpData,
  });
}
