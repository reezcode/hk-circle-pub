import 'package:hk_circle/modules/dashboard/data/entity/recap_invoice_response.dart';

class RecapInvoiceModel {
  final String parkInvoiceTotal;
  final String postInvoiceTotal;
  final String parkInvoiceVerified;
  final String postInvoiceVerified;
  final String parkInvoiceInProcess;
  final String postInvoiceInProcess;

  RecapInvoiceModel({
    required this.parkInvoiceTotal,
    required this.postInvoiceTotal,
    required this.parkInvoiceVerified,
    required this.postInvoiceVerified,
    required this.parkInvoiceInProcess,
    required this.postInvoiceInProcess,
  });

  factory RecapInvoiceModel.fromEntity(RecapInvoiceResponse entity) {
    final park = entity.data?.first;
    final post = entity.data?.last;

    return RecapInvoiceModel(
      parkInvoiceTotal: park?.parkInvoice?.total.toString() ?? '0',
      postInvoiceTotal: post?.postInvoice?.total.toString() ?? '0',
      parkInvoiceVerified: park?.parkInvoice?.verified.toString() ?? '0',
      postInvoiceVerified: post?.postInvoice?.verified.toString() ?? '0',
      parkInvoiceInProcess: park?.parkInvoice?.unverified.toString() ?? '0',
      postInvoiceInProcess: post?.postInvoice?.unverified.toString() ?? '0',
    );
  }
}
