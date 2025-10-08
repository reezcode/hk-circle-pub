class ApprovalModel {
  final String projectId;
  final String documentId;
  final ApprovalAction action;
  final String notes;
  final String? password;
  final String? otpCode;
  final DateTime? timestamp;

  ApprovalModel({
    required this.projectId,
    required this.documentId,
    required this.action,
    required this.notes,
    this.password,
    this.otpCode,
    this.timestamp,
  });
}

enum ApprovalAction {
  verify,
  reject,
}

class ApprovalResult {
  final bool success;
  final String message;
  final String? errorCode;

  ApprovalResult({
    required this.success,
    required this.message,
    this.errorCode,
  });
}

class OtpData {
  final int id;
  final String orderIdBap;
  final String orderIdBastb;
  final String pdfNameBap;
  final String pdfNameBastb;
  final String orderIdBulk;
  final String? tokenBulk;
  final String? orderIdK5;
  final String? pdfNameK5;

  const OtpData({
    required this.id,
    required this.orderIdBap,
    required this.orderIdBastb,
    required this.pdfNameBap,
    required this.pdfNameBastb,
    required this.orderIdBulk,
    this.tokenBulk,
    this.orderIdK5,
    this.pdfNameK5,
  });
}

class DocumentRecap {
  final int unmarked;
  final int valid;
  final int notValid;

  const DocumentRecap({
    required this.unmarked,
    required this.valid,
    required this.notValid,
  });
}

class Milestone {
  final String label;
  final String status;
  final bool posisiSaatIni;

  const Milestone({
    required this.label,
    required this.status,
    required this.posisiSaatIni,
  });
}

class Verification {
  final String step;
  final String status;
  final String label;
  final String verifikator;

  const Verification({
    required this.step,
    required this.status,
    required this.label,
    required this.verifikator,
  });
}

class ApprovalResponseData {
  final int id;
  final String noSpk;
  final String noBap;
  final String namaPerusahaan;
  final int statusInput;
  final String jenisKontrak;
  final String divisiUser;
  final String namaDivisi;
  final int idKontrakBaru;
  final int idLelang;
  final String noKontrak;
  final int idPengendalianSubkon;
  final int urutan;
  final String? caraPembayaran;
  final String? idRekDeb;
  final String? rekeningDebet;
  final String namaProyek;
  final double nilai;
  final bool needOtp;
  final bool canVerify;
  final List<Milestone> milestones;
  final List<Verification> verifications;
  final DocumentRecap documentRecap;

  const ApprovalResponseData({
    required this.id,
    required this.noSpk,
    required this.noBap,
    required this.namaPerusahaan,
    required this.statusInput,
    required this.jenisKontrak,
    required this.divisiUser,
    required this.namaDivisi,
    required this.idKontrakBaru,
    required this.idLelang,
    required this.noKontrak,
    required this.idPengendalianSubkon,
    required this.urutan,
    this.caraPembayaran,
    this.idRekDeb,
    this.rekeningDebet,
    required this.namaProyek,
    required this.nilai,
    required this.needOtp,
    required this.canVerify,
    required this.milestones,
    required this.verifications,
    required this.documentRecap,
  });
}

class ApprovalPasswordResponse {
  final String message;
  final bool needOtp;
  final ApprovalResponseData? data;
  final OtpData? otpData;
  final bool success;

  const ApprovalPasswordResponse({
    required this.message,
    required this.needOtp,
    this.data,
    this.otpData,
    required this.success,
  });
}

class OtpVerificationRequest {
  final int id;
  final String orderIdBap;
  final String orderIdBastb;
  final String pdfNameBap;
  final String pdfNameBastb;
  final String orderIdBulk;
  final String? tokenBulk;
  final String? orderIdK5;
  final String? pdfNameK5;
  final String otpCode;

  const OtpVerificationRequest({
    required this.id,
    required this.orderIdBap,
    required this.orderIdBastb,
    required this.pdfNameBap,
    required this.pdfNameBastb,
    required this.orderIdBulk,
    this.tokenBulk,
    this.orderIdK5,
    this.pdfNameK5,
    required this.otpCode,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id_bap': orderIdBap,
      'order_id_bastb': orderIdBastb,
      'pdf_name_bap': pdfNameBap,
      'pdf_name_bastb': pdfNameBastb,
      'order_id_bulk': orderIdBulk,
      'token_bulk': tokenBulk,
      'order_id_k5': orderIdK5,
      'pdf_name_k5': pdfNameK5,
      'otp_code': otpCode,
    };
  }
}

class OtpResendRequest {
  final int id;

  const OtpResendRequest({required this.id});

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

class OtpResult {
  final bool success;
  final String message;
  final String? otpCode;
  final String? errorCode;

  OtpResult({
    required this.success,
    required this.message,
    this.otpCode,
    this.errorCode,
  });
}
