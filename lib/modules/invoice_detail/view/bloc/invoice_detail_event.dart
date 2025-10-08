part of 'invoice_detail_bloc.dart';

sealed class InvoiceDetailEvent {
  const InvoiceDetailEvent();
}

class InvoiceDetailInitialized extends InvoiceDetailEvent {
  final String projectId;
  final String type;

  const InvoiceDetailInitialized({required this.projectId, required this.type});
}

class InvoiceLogRequested extends InvoiceDetailEvent {
  final String projectId;
  final String type;

  const InvoiceLogRequested({required this.projectId, required this.type});
}
