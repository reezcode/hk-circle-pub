import 'package:hk_circle/modules/dashboard/domain/models/recap_invoice_model.dart';

class RecapInvoiceUiModel {
  final String parkInvoiceTotal;
  final String postInvoiceTotal;
  final String parkInvoiceVerified;
  final String postInvoiceVerified;
  final String parkInvoiceInProcess;
  final String postInvoiceInProcess;

  RecapInvoiceUiModel({
    required this.parkInvoiceTotal,
    required this.postInvoiceTotal,
    required this.parkInvoiceVerified,
    required this.postInvoiceVerified,
    required this.parkInvoiceInProcess,
    required this.postInvoiceInProcess,
  });

  factory RecapInvoiceUiModel.fromModel(RecapInvoiceModel model) {
    return RecapInvoiceUiModel(
      parkInvoiceTotal: model.parkInvoiceTotal,
      postInvoiceTotal: model.postInvoiceTotal,
      parkInvoiceVerified: model.parkInvoiceVerified,
      postInvoiceVerified: model.postInvoiceVerified,
      parkInvoiceInProcess: model.parkInvoiceInProcess,
      postInvoiceInProcess: model.postInvoiceInProcess,
    );
  }

  factory RecapInvoiceUiModel.skeleton() {
    return RecapInvoiceUiModel(
      parkInvoiceTotal: '0',
      postInvoiceTotal: '0',
      parkInvoiceVerified: '0',
      postInvoiceVerified: '0',
      parkInvoiceInProcess: '0',
      postInvoiceInProcess: '0',
    );
  }
}
