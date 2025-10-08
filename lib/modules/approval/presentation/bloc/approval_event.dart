part of 'approval_bloc.dart';

abstract class ApprovalEvent {}

class ApprovalInitialized extends ApprovalEvent {
  final String projectId;
  final String documentId;
  final ApprovalAction action;
  final int belumDitandai;
  final int valid;
  final int tidakValid;
  final String docType;
  final String invType;

  ApprovalInitialized({
    required this.projectId,
    required this.documentId,
    required this.action,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    required this.docType,
    required this.invType,
  });
}

class ApprovalNotesChanged extends ApprovalEvent {
  final String notes;

  ApprovalNotesChanged(this.notes);
}

class ApprovalPasswordChanged extends ApprovalEvent {
  final String password;

  ApprovalPasswordChanged(this.password);
}

// New OTP Flow Events
class ApprovalPasswordValidatedWithData extends ApprovalEvent {
  final String password;

  ApprovalPasswordValidatedWithData({
    required this.password,
  });
}

class ApprovalOtpVerificationRequested extends ApprovalEvent {
  final OtpVerificationRequest request;
  final String docType;
  final String invType;

  ApprovalOtpVerificationRequested(this.request, this.docType, this.invType);
}

class ApprovalOtpResendRequested extends ApprovalEvent {
  final OtpResendRequest request;

  ApprovalOtpResendRequested(this.request);
}
