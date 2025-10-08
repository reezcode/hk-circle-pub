import '../models/approval_model.dart';

abstract class ApprovalRepository {
  Future<ApprovalResult> submitApproval(
    ApprovalModel approval,
    String docType,
    String invType,
  );

  Future<ApprovalPasswordResponse> submitApprovalWithPassword(
    ApprovalModel approval,
    String docType,
    String invType,
  );

  Future<ApprovalResult> verifyOtpWithRequest(
      OtpVerificationRequest request, String docType, String invType);

  Future<ApprovalResult> resendOtp(OtpResendRequest request);

  Future<bool> validatePassword(String password);
  Future<OtpResult> generateOtp(
      String projectId, String documentId, ApprovalAction action);
  Future<bool> verifyOtp(String otpCode, String projectId, String documentId);
}
