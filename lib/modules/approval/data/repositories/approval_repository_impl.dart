import 'package:dire_di_flutter/dire_di.dart';

import '../../domain/models/approval_model.dart';
import '../../domain/repositories/approval_repository.dart';
import '../sources/approval_datasource.dart';

@Repository()
class ApprovalRepositoryImpl implements ApprovalRepository {
  @Autowired()
  late ApprovalDatasource datasource;

  @override
  Future<ApprovalResult> submitApproval(
    ApprovalModel approval,
    String docType,
    String invType,
  ) async {
    final response =
        await datasource.submitApproval(approval, docType, invType);

    return ApprovalResult(
      success: response['success'] ?? false,
      message: response['message'] ?? '',
      errorCode: response['errorCode'],
    );
  }

  @override
  Future<bool> validatePassword(String password) {
    return datasource.validatePassword(password);
  }

  @override
  Future<ApprovalPasswordResponse> submitApprovalWithPassword(
    ApprovalModel approval,
    String docType,
    String invType,
  ) {
    return datasource.submitApprovalWithPassword(approval, docType, invType);
  }

  @override
  Future<ApprovalResult> verifyOtpWithRequest(
      OtpVerificationRequest request, String docType, String invType) async {
    final response = await datasource.verifyOtp(request, docType, invType);

    return ApprovalResult(
      success: response['success'] ?? false,
      message: response['message'] ?? '',
      errorCode: response['errorCode'],
    );
  }

  @override
  Future<ApprovalResult> resendOtp(OtpResendRequest request) async {
    final response = await datasource.resendOtp(request);

    return ApprovalResult(
      success: response['success'] ?? false,
      message: response['message'] ?? '',
      errorCode: response['errorCode'],
    );
  }

  // Legacy methods - keep for backward compatibility
  @override
  Future<OtpResult> generateOtp(
      String projectId, String documentId, ApprovalAction action) async {
    // Mock implementation for backward compatibility
    return OtpResult(
      success: true,
      message: 'OTP generated (legacy method)',
      otpCode: '123456',
      errorCode: null,
    );
  }

  @override
  Future<bool> verifyOtp(
      String otpCode, String projectId, String documentId) async {
    // Mock implementation for backward compatibility
    return otpCode == '123456';
  }
}
