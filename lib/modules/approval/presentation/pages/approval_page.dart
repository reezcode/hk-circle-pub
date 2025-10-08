import 'package:auto_route/auto_route.dart';
import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter/material.dart';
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
class ApprovalPage extends StatefulWidget {
  final String projectId;
  final String bapNumber;
  final ApprovalAction action;
  final int belumDitandai;
  final int valid;
  final int tidakValid;
  final String docType;
  final String invType;
  final String projectName;
  final String companyName;
  final String date;

  const ApprovalPage({
    super.key,
    required this.projectId,
    required this.bapNumber,
    required this.action,
    required this.belumDitandai,
    required this.valid,
    required this.tidakValid,
    required this.docType,
    required this.invType,
    required this.projectName,
    required this.companyName,
    required this.date,
  });

  @override
  State<ApprovalPage> createState() => _ApprovalPageState();
}

class _ApprovalPageState extends State<ApprovalPage> with DiCore, DiMixin {
  final _notesController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    approvalBloc.add(
      ApprovalInitialized(
        projectId: widget.projectId,
        documentId: widget.bapNumber,
        action: widget.action,
        belumDitandai: widget.belumDitandai,
        valid: widget.valid,
        tidakValid: widget.tidakValid,
        docType: widget.docType,
        invType: widget.invType,
      ),
    );
  }

  @override
  void dispose() {
    _notesController.dispose();
    _passwordController.dispose();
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
          widget.action == ApprovalAction.verify
              ? 'Verifikasi Park Invoice'
              : 'Reject Park Invoice',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: context.rsP(mobile: 16)),
            child: IconButton(
              icon: Container(
                padding: EdgeInsets.all(context.rsP(mobile: 8)),
                decoration: const BoxDecoration(
                  color: AppColors.textSecondary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.help_outline,
                  color: AppColors.onPrimary,
                  size: ResponsiveUtils.getResponsiveIconSize(context,
                      mobile: 20),
                ),
              ),
              onPressed: () => _showHelpDialog(),
            ),
          ),
        ],
      ),
      body: BlocConsumer<ApprovalBloc, ApprovalState>(
        bloc: approvalBloc,
        listener: (context, state) {
          if (state is ApprovalPasswordInvalid) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Password tidak valid. Minimal 6 karakter.'),
                backgroundColor: Colors.orange,
              ),
            );
          }

          // New OTP Flow States
          if (state is ApprovalPasswordValidatedWithOtpData) {
            if (state.needOtp) {
              // Navigate to OTP verification page with required data
              routerService.push(OtpVerificationRoute(
                projectId: widget.projectId,
                documentId: widget.bapNumber,
                action: widget.action,
                notes: _notesController.text,
                belumDitandai: widget.belumDitandai,
                valid: widget.valid,
                tidakValid: widget.tidakValid,
                otpMessage: state.message,
                docType: widget.docType,
                invType: widget.invType,
                projectName: widget.projectName,
                companyName: widget.companyName,
                date: widget.date,
                bapNumber: widget.bapNumber,
                otpData: state.otpData,
              ));
            } else {
              // Direct approval without OTP
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.success,
                ),
              );
              routerService.pop();
              invoiceDetailBloc.add(InvoiceDetailInitialized(
                projectId: widget.projectId,
                type: widget.docType,
              ));
            }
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
                        const TextSpan(text: 'Anda akan melakukan '),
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
                        const TextSpan(
                            text: ' dokumen untuk Park Invoice berikut'),
                      ],
                    ),
                  ),
                  24.vGap,

                  _buildDivider(),
                  16.vGap,

                  _buildProjectInfo(),
                  24.vGap,

                  DocumentSummaryWidget(
                    belumDitandai: state.belumDitandai,
                    valid: state.valid,
                    tidakValid: state.tidakValid,
                  ),
                  24.vGap,

                  _buildDivider(),
                  24.vGap,

                  _buildNotesSection(state),
                  24.vGap,

                  _buildWarningMessage(),
                  24.vGap,

                  _buildPasswordSection(state),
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
                onPressed:
                    state is ApprovalLoading ? null : () => _handleSubmit(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: AppColors.onPrimary,
                  padding:
                      EdgeInsets.symmetric(vertical: context.rsP(mobile: 16)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: state is ApprovalLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.onPrimary,
                          ),
                        ),
                      )
                    : Text(
                        'SUBMIT',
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
      height: 1,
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
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotesSection(ApprovalState state) {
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
        12.vGap,
        Container(
          padding: EdgeInsets.all(context.rsP(mobile: 16)),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border:
                Border.all(color: AppColors.disabled.withValues(alpha: 0.3)),
          ),
          child: TextFormField(
            controller: _notesController,
            maxLines: 4,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'File SPT dan faktur pajak tidak sesuai tanggalnya',
              hintStyle: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary.withValues(alpha: 0.7),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            onChanged: (value) {
              approvalBloc.add(ApprovalNotesChanged(value));
            },
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Catatan harus diisi';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildWarningMessage() {
    return Container(
      padding: EdgeInsets.all(context.rsP(mobile: 12)),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning,
            color: AppColors.error,
            size: context.rsF(mobile: 20),
          ),
          12.hGap,
          Expanded(
            child: Text(
              'Pastikan semua data sudah sesuai',
              style: AppTextStyles.body.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordSection(ApprovalState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password Akun HK-Circle',
          style: AppTextStyles.subtitle.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        12.vGap,
        Container(
          padding: EdgeInsets.all(context.rsP(mobile: 16)),
          decoration: BoxDecoration(
            color: AppColors.disabled.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border:
                Border.all(color: AppColors.disabled.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(context.rsP(mobile: 12)),
                decoration: BoxDecoration(
                  color: AppColors.disabled.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.lock,
                  color: AppColors.textSecondary,
                  size: context.rsF(mobile: 24),
                ),
              ),
              16.hGap,
              Expanded(
                child: TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '• • • • • •',
                    hintStyle: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: context.rsF(mobile: 18),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    approvalBloc.add(ApprovalPasswordChanged(value));
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password harus diisi';
                    }
                    if (value.length < 6) {
                      return 'Password minimal 6 karakter';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      // Use new OTP flow with password
      approvalBloc.add(ApprovalPasswordValidatedWithData(
        password: _passwordController.text,
      ));
    }
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Bantuan',
          style: AppTextStyles.subtitle.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          widget.action == ApprovalAction.verify
              ? 'Halaman ini digunakan untuk melakukan verifikasi dokumen Park Invoice. Pastikan semua data sudah benar sebelum melakukan verifikasi.'
              : 'Halaman ini digunakan untuk menolak dokumen Park Invoice. Berikan catatan yang jelas mengenai alasan penolakan.',
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Mengerti',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
