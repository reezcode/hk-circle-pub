import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/core/extensions/gap_x.dart';
import 'package:hk_circle/core/routers/app_router.dart';
import 'package:hk_circle/core/utils/responsive_utils.dart';
import 'package:hk_circle/design/components/document_summary_widget.dart';
import 'package:hk_circle/design/style/app_colors.dart';
import 'package:hk_circle/design/style/app_text_styles.dart';
import 'package:hk_circle/modules/invoice_detail/view/bloc/invoice_detail_bloc.dart';

import '../../domain/models/approval_model.dart';
import '../bloc/approval_bloc.dart';

@RoutePage()
class OtpVerificationPage extends StatefulWidget {
  final String projectId;
  final String documentId;
  final ApprovalAction action;
  final String notes;
  final int belumDitandai;
  final int valid;
  final int tidakValid;
  final String otpMessage;
  final String docType;
  final String invType;
  final String projectName;
  final String companyName;
  final String date;
  final String bapNumber;
  final OtpData? otpData; // New: OTP data from previous approval step

  const OtpVerificationPage({
    super.key,
    required this.projectId,
    required this.documentId,
    required this.action,
    required this.notes,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    required this.otpMessage,
    required this.docType,
    required this.invType,
    required this.projectName,
    required this.companyName,
    required this.date,
    required this.bapNumber,
    this.otpData,
  });

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage>
    with DiCore, DiMixin {
  final List<TextEditingController> _otpControllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  final _formKey = GlobalKey<FormState>();

  // OTP expiry timer (15 minutes)
  Timer? _otpExpiryTimer;
  int _otpRemainingSeconds = 15 * 60; // 15 minutes in seconds
  bool _isOtpExpired = false;

  // Resend timer (1 minute)
  Timer? _resendTimer;
  int _resendRemainingSeconds = 60; // 1 minute in seconds
  bool _canResend = false;

  bool get _isOtpComplete =>
      _otpControllers.every((controller) => controller.text.isNotEmpty);

  String get _otpCode => _otpControllers.map((c) => c.text).join();

  @override
  void initState() {
    super.initState();
    _startOtpExpiryTimer();
    _startResendTimer();

    approvalBloc.add(
      ApprovalInitialized(
        docType: widget.docType,
        invType: widget.invType,
        projectId: widget.projectId,
        documentId: widget.documentId,
        action: widget.action,
        belumDitandai: widget.belumDitandai,
        valid: widget.valid,
        tidakValid: widget.tidakValid,
      ),
    );
  }

  @override
  void dispose() {
    _otpExpiryTimer?.cancel();
    _resendTimer?.cancel();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => routerService.pop(),
        ),
        centerTitle: false,
        title: Text(
          'Verifikasi OTP',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocConsumer<ApprovalBloc, ApprovalState>(
        bloc: approvalBloc,
        listener: (context, state) {
          if (state is ApprovalError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Kode OTP tidak valid: ${state.error}'),
                backgroundColor: Colors.orange,
              ),
            );
            _clearOtpFields();
          }

          if (state is ApprovalOtpVerificationSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success,
              ),
            );
            routerService.replaceAll([
              DashboardRoute(),
              InvoiceDetailRoute(
                  projectId: widget.projectId,
                  invType: widget.invType,
                  docType: widget.docType)
            ]).then((_) {
              invoiceDetailBloc.add(InvoiceDetailInitialized(
                projectId: widget.projectId,
                type: widget.docType,
              ));
            });
          }

          if (state is ApprovalOtpResendSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.info,
              ),
            );
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(context.rsP(mobile: 16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header description
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.5,
                      ),
                      children: [
                        const TextSpan(
                            text: 'Masukkan kode OTP untuk melanjutkan '),
                        TextSpan(
                          text: widget.action == ApprovalAction.verify
                              ? 'verifikasi'
                              : 'penolakan',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: widget.action == ApprovalAction.verify
                                ? AppColors.success
                                : AppColors.error,
                          ),
                        ),
                        const TextSpan(text: ' dokumen Park Invoice'),
                      ],
                    ),
                  ),
                  24.vGap,

                  // Project info divider
                  _buildDivider(),
                  16.vGap,

                  // Project info
                  _buildProjectInfo(),
                  24.vGap,

                  // Document summary
                  DocumentSummaryWidget(
                    belumDitandai: state.belumDitandai,
                    valid: state.valid,
                    tidakValid: state.tidakValid,
                  ),
                  24.vGap,

                  // Show notes from previous step
                  _buildNotesPreview(),
                  24.vGap,

                  // Divider
                  _buildDivider(),
                  24.vGap,

                  // OTP message
                  _buildOtpMessage(),
                  24.vGap,

                  // OTP input section
                  _buildOtpSection(),
                  24.vGap,

                  // Resend OTP section
                  _buildResendSection(state),
                  100.vGap, // Bottom padding for submit button
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<ApprovalBloc, ApprovalState>(
        bloc: approvalBloc,
        builder: (context, state) {
          return Container(
            padding: EdgeInsets.all(context.rsP(mobile: 16)),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: AppColors.disabled.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (state is ApprovalOtpVerificationLoading ||
                        !_isOtpComplete ||
                        _isOtpExpired)
                    ? null
                    : () => _handleVerifyOtp(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: AppColors.onPrimary,
                  padding:
                      EdgeInsets.symmetric(vertical: context.rsP(mobile: 14)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: state is ApprovalOtpVerificationLoading
                    ? SizedBox(
                        height: context.rsH(mobile: 20),
                        width: context.rsW(mobile: 20),
                        child: CircularProgressIndicator(
                          strokeWidth: context.rsW(mobile: 2),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.onPrimary,
                          ),
                        ),
                      )
                    : Text(
                        _isOtpExpired ? 'OTP KEDALUWARSA' : 'VERIFIKASI OTP',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.onPrimary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: context.rsH(mobile: 1),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.grey,
            Colors.transparent,
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }

  Widget _buildProjectInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        _buildInfoRow('Proyek', widget.projectName),
        _buildInfoRow('Rekanan', widget.companyName),
        _buildInfoRow('BAP', widget.bapNumber),
        _buildInfoRow('Tgl', widget.date),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          ': ',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Catatan',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        8.vGap,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(context.rsP(mobile: 16)),
          decoration: BoxDecoration(
            color: AppColors.disabled.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border:
                Border.all(color: AppColors.disabled.withValues(alpha: 0.3)),
          ),
          child: Text(
            widget.notes.isEmpty ? 'Tidak ada catatan' : widget.notes,
            style: AppTextStyles.body.copyWith(
              color: widget.notes.isEmpty
                  ? AppColors.textSecondary
                  : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpMessage() {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 16)),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: AppColors.primary,
            size: context.rsW(mobile: 20),
          ),
          12.hGap,
          Expanded(
            child: Text(
              widget.otpMessage,
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Masukkan Kode OTP',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        12.vGap,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(6, (index) => _buildOtpField(index)),
        ),
      ],
    );
  }

  Widget _buildOtpField(int index) {
    return SizedBox(
      width:
          ResponsiveUtils.getResponsiveWidth(context, mobile: 45, tablet: 50) ??
              45,
      height:
          ResponsiveUtils.getResponsiveWidth(context, mobile: 55, tablet: 60) ??
              55,
      child: TextFormField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppTextStyles.subtitle.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.disabled),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.disabled),
          ),
          fillColor: AppColors.surface,
          filled: true,
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            // Move to next field
            if (index < 5) {
              _focusNodes[index + 1].requestFocus();
            } else {
              _focusNodes[index].unfocus();
            }
          } else {
            // Move to previous field
            if (index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          }

          // Update state
          setState(() {});
        },
        onTap: () {
          _otpControllers[index].selection = TextSelection.fromPosition(
            TextPosition(offset: _otpControllers[index].text.length),
          );
        },
      ),
    );
  }

  Widget _buildResendSection(ApprovalState state) {
    return Column(
      children: [
        // Timer display
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _isOtpExpired
                ? AppColors.error.withValues(alpha: 0.1)
                : AppColors.secondary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isOtpExpired ? Icons.error_outline : Icons.timer,
                size: 16,
                color:
                    _isOtpExpired ? AppColors.error : AppColors.textSecondary,
              ),
              8.hGap,
              Text(
                _isOtpExpired
                    ? 'Kode OTP telah kedaluwarsa'
                    : 'Kode akan kedaluwarsa dalam ${_formatTime(_otpRemainingSeconds)}',
                style: AppTextStyles.small.copyWith(
                  color:
                      _isOtpExpired ? AppColors.error : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        16.vGap,

        // Resend button
        Center(
          child: TextButton(
            onPressed:
                _canResend && !_isOtpExpired ? () => _handleResendOtp() : null,
            child: Text(
              _canResend
                  ? 'Kirim ulang kode OTP'
                  : 'Tunggu ${_formatTime(_resendRemainingSeconds)} untuk kirim ulang',
              style: AppTextStyles.body.copyWith(
                color: (_canResend && !_isOtpExpired)
                    ? AppColors.primary
                    : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
                decoration: (_canResend && !_isOtpExpired)
                    ? TextDecoration.underline
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _startOtpExpiryTimer() {
    _otpExpiryTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_otpRemainingSeconds > 0) {
        setState(() {
          _otpRemainingSeconds--;
        });
      } else {
        setState(() {
          _isOtpExpired = true;
        });
        timer.cancel();
      }
    });
  }

  void _startResendTimer() {
    setState(() {
      _canResend = false;
      _resendRemainingSeconds = 60; // 1 minute
    });

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendRemainingSeconds > 0) {
        setState(() {
          _resendRemainingSeconds--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  void _resetResendTimer() {
    _resendTimer?.cancel();
    _startResendTimer();
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _handleVerifyOtp() {
    if (_isOtpComplete && !_isOtpExpired && widget.otpData != null) {
      final otpRequest = OtpVerificationRequest(
        id: widget.otpData!.id,
        orderIdBap: widget.otpData!.orderIdBap,
        orderIdBastb: widget.otpData!.orderIdBastb,
        pdfNameBap: widget.otpData!.pdfNameBap,
        pdfNameBastb: widget.otpData!.pdfNameBastb,
        orderIdBulk: widget.otpData!.orderIdBulk,
        tokenBulk: widget.otpData!.tokenBulk,
        orderIdK5: widget.otpData!.orderIdK5,
        pdfNameK5: widget.otpData!.pdfNameK5,
        otpCode: _otpCode,
      );

      approvalBloc.add(ApprovalOtpVerificationRequested(
          otpRequest, widget.docType, widget.invType));
    }
  }

  void _handleResendOtp() {
    if (_canResend && !_isOtpExpired && widget.otpData != null) {
      _clearOtpFields();
      _resetResendTimer();

      final resendRequest = OtpResendRequest(
        id: widget.otpData!.id,
      );

      approvalBloc.add(ApprovalOtpResendRequested(resendRequest));
    }
  }

  void _clearOtpFields() {
    for (var controller in _otpControllers) {
      controller.clear();
    }
    _focusNodes[0].requestFocus();
    setState(() {});
  }
}
