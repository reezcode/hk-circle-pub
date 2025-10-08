class Endpoint {
  static const String login = "login";
  static const String saveDeviceToken = "save-device-token";
  static const String me = "me";
  static const String recapInvoice = "dashboard/recap-invoice";
  static const String approvalByRole = "dashboard/approval-by-jabatan/list";
  static const String recapInvoiceProject = "proyek/recap-invoice/list";
  static const String parkInvoiceSummary = "park-invoice";
  static const String parkInvoiceList = "park-invoice";
  static String invoiceDetail(String id, String type) =>
      "$type-invoice/show/$id";
  static String invoiceDocument(String id, String type) =>
      "$type-invoice/documents/list?id=$id";
  static const String postInvoiceList = "post-invoice/list";
  static const String postInvoiceSummary = "post-invoice/summary";
  static String invoiceLog(String id, String type) =>
      "$type-invoice/log/list?id=$id";
  static const String divisiDataset = "divisi/dataset";
  static String proyekDataset(String divisiKode) =>
      "proyek/dataset?divisi_kode=$divisiKode";
  static const String jenisKontrakDataset = "public/jenis-kontrak/dataset";

  static const String setValidityDocument =
      "park-invoice/documents/update-status";

  static const String notificationList = "notification/list";

  // Approval endpoints
  static String approvalVerification(String docType, String invType) =>
      invType.isNotEmpty
          ? '$docType-invoice/$invType/verif'
          : '$docType-invoice/verif';

  static String approvalOtpVerification(String docType, String invType) =>
      // "$docType-invoice/$invType/verif-evp/validasi-otp";
      "park-invoice/$invType/verif-otp";
  static String approvalOtpResend = "park-invoice/bujk/verif-evp/resend-otp";
}
