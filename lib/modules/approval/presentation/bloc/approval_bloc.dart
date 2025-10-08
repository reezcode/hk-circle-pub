import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../domain/models/approval_model.dart';
import '../../domain/usecases/approval_usecases.dart';

part 'approval_event.dart';
part 'approval_state.dart';

@Controller()
class ApprovalBloc extends Bloc<ApprovalEvent, ApprovalState> {
  @Autowired()
  late SubmitApprovalUseCase submitApprovalUseCase;

  @Autowired()
  late SubmitApprovalWithPasswordUseCase submitApprovalWithPasswordUseCase;

  @Autowired()
  late VerifyOtpWithRequestUseCase verifyOtpWithRequestUseCase;

  @Autowired()
  late ResendOtpUseCase resendOtpUseCase;

  String _docType = '';
  String _invType = '';

  ApprovalBloc()
      : super(const ApprovalInitial(
          projectId: '',
          documentId: '',
          action: ApprovalAction.verify,
          belumDitandai: 0,
          valid: 0,
          tidakValid: 0,
        )) {
    on<ApprovalInitialized>(_onApprovalInitialized);
    on<ApprovalNotesChanged>(_onApprovalNotesChanged);
    on<ApprovalPasswordChanged>(_onApprovalPasswordChanged);

    // New OTP Flow Events
    on<ApprovalPasswordValidatedWithData>(_onApprovalPasswordValidatedWithData);
    on<ApprovalOtpVerificationRequested>(_onApprovalOtpVerificationRequested);
    on<ApprovalOtpResendRequested>(_onApprovalOtpResendRequested);
  }

  Future<void> _onApprovalInitialized(
    ApprovalInitialized event,
    Emitter<ApprovalState> emit,
  ) async {
    // Store doc and invoice types
    _docType = event.docType;
    _invType = event.invType;

    emit(ApprovalInitial(
      projectId: event.projectId,
      documentId: event.documentId,
      action: event.action,
      belumDitandai: event.belumDitandai,
      valid: event.valid,
      tidakValid: event.tidakValid,
    ));
  }

  void _onApprovalNotesChanged(
    ApprovalNotesChanged event,
    Emitter<ApprovalState> emit,
  ) {
    emit(ApprovalFormUpdated(
      projectId: state.projectId,
      documentId: state.documentId,
      action: state.action,
      notes: event.notes,
      password: state.password,
      otpCode: state.otpCode,
      belumDitandai: state.belumDitandai,
      valid: state.valid,
      tidakValid: state.tidakValid,
    ));
  }

  void _onApprovalPasswordChanged(
    ApprovalPasswordChanged event,
    Emitter<ApprovalState> emit,
  ) {
    emit(ApprovalFormUpdated(
      projectId: state.projectId,
      documentId: state.documentId,
      action: state.action,
      notes: state.notes,
      password: event.password,
      otpCode: state.otpCode,
      belumDitandai: state.belumDitandai,
      valid: state.valid,
      tidakValid: state.tidakValid,
    ));
  }

  // New OTP Flow Event Handlers
  Future<void> _onApprovalPasswordValidatedWithData(
    ApprovalPasswordValidatedWithData event,
    Emitter<ApprovalState> emit,
  ) async {
    emit(ApprovalLoading(
      projectId: state.projectId,
      documentId: state.documentId,
      action: state.action,
      notes: state.notes,
      password: state.password,
      otpCode: state.otpCode,
      belumDitandai: state.belumDitandai,
      valid: state.valid,
      tidakValid: state.tidakValid,
    ));

    try {
      final approval = ApprovalModel(
        projectId: state.projectId,
        documentId: state.documentId,
        action: state.action,
        notes: state.notes,
        password: event.password,
      );

      final response = await submitApprovalWithPasswordUseCase.call(
        approval,
        _docType,
        _invType,
      );

      emit(ApprovalPasswordValidatedWithOtpData(
        message: response.message,
        projectId: state.projectId,
        documentId: state.documentId,
        action: state.action,
        notes: state.notes,
        needOtp: response.needOtp,
        password: event.password,
        otpCode: state.otpCode,
        belumDitandai: state.belumDitandai,
        valid: state.valid,
        tidakValid: state.tidakValid,
        approvalData: response.data,
        otpData: response.otpData,
      ));
    } catch (error) {
      emit(ApprovalError(
        error: 'Gagal memvalidasi password: ${error.toString()}',
        projectId: state.projectId,
        documentId: state.documentId,
        action: state.action,
        notes: state.notes,
        password: state.password,
        otpCode: state.otpCode,
        belumDitandai: state.belumDitandai,
        valid: state.valid,
        tidakValid: state.tidakValid,
      ));
    }
  }

  Future<void> _onApprovalOtpVerificationRequested(
    ApprovalOtpVerificationRequested event,
    Emitter<ApprovalState> emit,
  ) async {
    emit(ApprovalOtpVerificationLoading(
      projectId: state.projectId,
      documentId: state.documentId,
      action: state.action,
      notes: state.notes,
      password: state.password,
      otpCode: event.request.otpCode,
      belumDitandai: state.belumDitandai,
      valid: state.valid,
      tidakValid: state.tidakValid,
      approvalData: state.approvalData,
      otpData: state.otpData,
    ));

    try {
      final result = await verifyOtpWithRequestUseCase.call(
          event.request, event.docType, event.invType);

      if (result.success) {
        emit(ApprovalOtpVerificationSuccess(
          message: result.message,
          projectId: state.projectId,
          documentId: state.documentId,
          action: state.action,
          notes: state.notes,
          password: state.password,
          otpCode: event.request.otpCode,
          belumDitandai: state.belumDitandai,
          valid: state.valid,
          tidakValid: state.tidakValid,
          approvalData: state.approvalData,
          otpData: state.otpData,
        ));
      } else {
        emit(ApprovalError(
          error: result.message,
          projectId: state.projectId,
          documentId: state.documentId,
          action: state.action,
          notes: state.notes,
          password: state.password,
          otpCode: state.otpCode,
          belumDitandai: state.belumDitandai,
          valid: state.valid,
          tidakValid: state.tidakValid,
        ));
      }
    } catch (error, stackTrace) {
      await Sentry.captureException(error, stackTrace: stackTrace);
      emit(ApprovalError(
        error: 'Gagal memverifikasi OTP: ${error.toString()}',
        projectId: state.projectId,
        documentId: state.documentId,
        action: state.action,
        notes: state.notes,
        password: state.password,
        otpCode: state.otpCode,
        belumDitandai: state.belumDitandai,
        valid: state.valid,
        tidakValid: state.tidakValid,
      ));
    }
  }

  Future<void> _onApprovalOtpResendRequested(
    ApprovalOtpResendRequested event,
    Emitter<ApprovalState> emit,
  ) async {
    try {
      final result = await resendOtpUseCase.call(event.request);

      if (result.success) {
        emit(ApprovalOtpResendSuccess(
          message: result.message,
          projectId: state.projectId,
          documentId: state.documentId,
          action: state.action,
          notes: state.notes,
          password: state.password,
          otpCode: state.otpCode,
          belumDitandai: state.belumDitandai,
          valid: state.valid,
          tidakValid: state.tidakValid,
          approvalData: state.approvalData,
          otpData: state.otpData,
        ));
      } else {
        emit(ApprovalError(
          error: result.message,
          projectId: state.projectId,
          documentId: state.documentId,
          action: state.action,
          notes: state.notes,
          password: state.password,
          otpCode: state.otpCode,
          belumDitandai: state.belumDitandai,
          valid: state.valid,
          tidakValid: state.tidakValid,
        ));
      }
    } catch (error, stackTrace) {
      await Sentry.captureException(error, stackTrace: stackTrace);
      emit(ApprovalError(
        error: 'Gagal mengirim ulang OTP: ${error.toString()}',
        projectId: state.projectId,
        documentId: state.documentId,
        action: state.action,
        notes: state.notes,
        password: state.password,
        otpCode: state.otpCode,
        belumDitandai: state.belumDitandai,
        valid: state.valid,
        tidakValid: state.tidakValid,
      ));
    }
  }
}
