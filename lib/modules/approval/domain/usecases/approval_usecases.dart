import 'package:dire_di_flutter/dire_di.dart';

import '../models/approval_model.dart';
import '../repositories/approval_repository.dart';

@UseCase()
class SubmitApprovalUseCase {
  @Autowired()
  late ApprovalRepository repository;

  Future<ApprovalResult> call(
    ApprovalModel approval,
    String docType,
    String invType,
  ) {
    return repository.submitApproval(approval, docType, invType);
  }
}

@UseCase()
class SubmitApprovalWithPasswordUseCase {
  @Autowired()
  late ApprovalRepository repository;

  Future<ApprovalPasswordResponse> call(
    ApprovalModel approval,
    String docType,
    String invType,
  ) {
    return repository.submitApprovalWithPassword(approval, docType, invType);
  }
}

@UseCase()
class VerifyOtpWithRequestUseCase {
  @Autowired()
  late ApprovalRepository repository;

  Future<ApprovalResult> call(
      OtpVerificationRequest request, String docType, String invType) {
    return repository.verifyOtpWithRequest(request, docType, invType);
  }
}

@UseCase()
class ResendOtpUseCase {
  @Autowired()
  late ApprovalRepository repository;

  Future<ApprovalResult> call(OtpResendRequest request) {
    return repository.resendOtp(request);
  }
}
