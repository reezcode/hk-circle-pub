import 'dart:developer';

import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/config/endpoint.dart';
import 'package:hk_circle/core/network/rs_api.dart';

import '../../domain/models/approval_model.dart';

@DataSource()
class ApprovalDatasource with DiCore {
  Future<Map<String, dynamic>> submitApproval(
    ApprovalModel approval,
    String docType,
    String invType,
  ) async {
    try {
      // Convert ApprovalAction to API status
      final status =
          approval.action == ApprovalAction.verify ? 'APPROVE' : 'REJECT';

      // Prepare request body
      final body = {
        'id': int.parse(approval.projectId),
        'status': status,
        'password': approval.password,
      };

      // Add description if notes are provided
      if (approval.notes.isNotEmpty) {
        body['description'] = approval.notes;
      }

      // Make API call to dynamic endpoint
      final response = await get<RsAPI>().post<Map<String, dynamic>>(
        endpoint: Endpoint.approvalVerification(docType, invType),
        data: body,
        fromJson: (json) => json,
      );

      if (response.isSuccess) {
        return {
          'success': true,
          'message':
              response.getData()['message'] ?? 'Approval berhasil diproses',
          'data': response.getDataOrNull(),
        };
      } else {
        return {
          'success': false,
          'message': response.getErrorMessage() ?? 'Gagal memproses approval',
        };
      }
    } catch (error) {
      log(error.toString(), name: 'ApprovalDatasource.submitApproval');
      return {
        'success': false,
        'message': 'Gagal memproses approval: ${error.toString()}',
      };
    }
  }

  Future<bool> validatePassword(String password) async {
    return password.isNotEmpty && password.length >= 6;
  }

  Future<ApprovalPasswordResponse> submitApprovalWithPassword(
    ApprovalModel approval,
    String docType,
    String invType,
  ) async {
    try {
      // Convert ApprovalAction to API status
      final status =
          approval.action == ApprovalAction.verify ? 'APPROVE' : 'REJECT';

      // Prepare request body
      final body = {
        'id': int.parse(approval.projectId),
        'status': status,
        'password': approval.password,
      };

      // Add description if notes are provided
      if (approval.notes.isNotEmpty) {
        body['description'] = approval.notes;
      }

      // Make API call to verification endpoint (first step)
      final response = await get<RsAPI>().post<Map<String, dynamic>>(
        endpoint: Endpoint.approvalVerification(docType, invType),
        data: body,
        fromJson: (json) => json,
      );

      if (response.isSuccess) {
        final data = response.getData();
        return ApprovalPasswordResponse(
          message: data['message'] ?? 'Approval berhasil diproses',
          needOtp: data['need_otp'] ?? false,
          // data: _mapToApprovalData(data['data']),
          data: null,
          otpData: data['need_otp'] == true &&
                  data['otp_data'] != null &&
                  data['otp_data'] is Map<String, dynamic>
              ? _mapToOtpData(data['otp_data'])
              : null,
          success: true,
        );
      } else {
        throw Exception(
            response.getErrorMessage() ?? 'Gagal memproses approval');
      }
    } catch (error, stackTrace) {
      log(stackTrace.toString(),
          name: 'ApprovalDatasource.submitApprovalWithPassword');
      throw Exception('Gagal memproses approval: ${error.toString()}');
    }
  }

  Future<Map<String, dynamic>> verifyOtp(
      OtpVerificationRequest request, String docType, String invType) async {
    try {
      // Make API call to OTP verification endpoint (second step)
      final response = await get<RsAPI>().post<Map<String, dynamic>>(
        endpoint: Endpoint.approvalOtpVerification(docType, invType),
        data: request.toJson(),
        fromJson: (json) => json,
      );

      if (response.isSuccess) {
        return {
          'success': true,
          'message':
              response.getData()['message'] ?? 'OTP verification successful',
          'data': response.getDataOrNull(),
        };
      } else {
        return {
          'success': false,
          'message': response.getErrorMessage() ?? 'OTP verification failed',
        };
      }
    } catch (error) {
      return {
        'success': false,
        'message': 'Gagal memverifikasi OTP: ${error.toString()}',
      };
    }
  }

  Future<Map<String, dynamic>> resendOtp(OtpResendRequest request) async {
    try {
      // Make API call to resend OTP endpoint
      final response = await get<RsAPI>().post<Map<String, dynamic>>(
        endpoint: Endpoint.approvalOtpResend,
        data: request.toJson(),
        fromJson: (json) => json,
      );

      if (response.isSuccess) {
        return {
          'success': true,
          'message':
              response.getData()['message'] ?? 'OTP berhasil dikirim ulang',
          'data': response.getDataOrNull(),
        };
      } else {
        return {
          'success': false,
          'message': response.getErrorMessage() ?? 'Gagal mengirim ulang OTP',
        };
      }
    } catch (error) {
      return {
        'success': false,
        'message': 'Gagal mengirim ulang OTP: ${error.toString()}',
      };
    }
  }

  // Helper methods to map API response to models
  ApprovalResponseData _mapToApprovalData(Map<String, dynamic> data) {
    return ApprovalResponseData(
      id: data['id'],
      noSpk: data['no_spk'] ?? '',
      noBap: data['no_bap'] ?? '',
      namaPerusahaan: data['nama_perusahaan'] ?? '',
      statusInput: data['status_input'] ?? 0,
      jenisKontrak: data['jenis_kontrak'] ?? '',
      divisiUser: data['divisi_user'] ?? '',
      namaDivisi: data['nama_divisi'] ?? '',
      idKontrakBaru: data['id_kontrak_baru'] ?? 0,
      idLelang: data['id_lelang'] ?? 0,
      noKontrak: data['no_kontrak'] ?? '',
      idPengendalianSubkon: data['id_pengendalian_subkon'] ?? 0,
      urutan: data['urutan'] ?? 0,
      caraPembayaran: data['cara_pembayaran'],
      idRekDeb: data['id_rek_deb'],
      rekeningDebet: data['rekening_debet'],
      namaProyek: data['nama_proyek'] ?? '',
      nilai: (data['nilai'] ?? 0.0).toDouble(),
      needOtp: data['need_otp'] ?? false,
      canVerify: data['can_verify'] ?? false,
      milestones: (data['milestones'] as List? ?? [])
          .map((m) => Milestone(
                label: m['label'] ?? '',
                status: m['status'] ?? '',
                posisiSaatIni: m['posisi_saat_ini'] ?? false,
              ))
          .toList(),
      verifications: (data['verifications'] as List? ?? [])
          .map((v) => Verification(
                step: v['step'] ?? '',
                status: v['status'] ?? '',
                label: v['label'] ?? '',
                verifikator: v['verifikator'] ?? '',
              ))
          .toList(),
      documentRecap: DocumentRecap(
        unmarked: data['document_recap']?['unmarked'] ?? 0,
        valid: data['document_recap']?['valid'] ?? 0,
        notValid: data['document_recap']?['not_valid'] ?? 0,
      ),
    );
  }

  OtpData _mapToOtpData(Map<String, dynamic>? data) {
    if (data == null) {
      throw Exception('OTP data is null');
    }
    return OtpData(
      id: data['id'],
      orderIdBap: data['order_id_bap'] ?? '',
      orderIdBastb: data['order_id_bastb'] ?? '',
      pdfNameBap: data['pdf_name_bap'] ?? '',
      pdfNameBastb: data['pdf_name_bastb'] ?? '',
      orderIdBulk: data['order_id_bulk'] ?? '',
      tokenBulk: data['token_bulk'],
      orderIdK5: data['order_id_k5'],
      pdfNameK5: data['pdf_name_k5'],
    );
  }
}
