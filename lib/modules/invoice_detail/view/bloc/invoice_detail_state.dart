part of 'invoice_detail_bloc.dart';

abstract class InvoiceDetailState extends Equatable {
  final DetailUiModel? projectDetail;
  final InvoiceLogUiModel? logData;

  const InvoiceDetailState({
    this.projectDetail,
    this.logData,
  });

  InvoiceDetailStateLoading toLoading({
    DetailUiModel? projectDetail,
  }) {
    return InvoiceDetailStateLoading(
      projectDetail: projectDetail ?? this.projectDetail,
    );
  }

  InvoiceDetailStateLoaded toLoaded({
    required DetailUiModel projectDetail,
  }) {
    return InvoiceDetailStateLoaded(
      projectDetail: projectDetail,
    );
  }

  InvoiceDetailStateError toError({
    required String error,
    DetailUiModel? projectDetail,
  }) {
    return InvoiceDetailStateError(
      error: error,
      projectDetail: projectDetail ?? this.projectDetail,
    );
  }

  InvoiceLogStateLoading toLogLoading({
    DetailUiModel? projectDetail,
  }) {
    return InvoiceLogStateLoading(
      projectDetail: projectDetail ?? this.projectDetail,
    );
  }

  InvoiceLogStateLoaded toLogLoaded({
    required InvoiceLogUiModel logData,
    DetailUiModel? projectDetail,
  }) {
    return InvoiceLogStateLoaded(
      logData: logData,
      projectDetail: projectDetail ?? this.projectDetail,
    );
  }

  InvoiceLogStateError toLogError({
    required String error,
    DetailUiModel? projectDetail,
  }) {
    return InvoiceLogStateError(
      error: error,
      projectDetail: projectDetail ?? this.projectDetail,
    );
  }
}

class InvoiceDetailStateInitial extends InvoiceDetailState {
  const InvoiceDetailStateInitial() : super();

  @override
  List<Object?> get props => [projectDetail, logData];
}

class InvoiceDetailStateLoading extends InvoiceDetailState {
  const InvoiceDetailStateLoading({
    super.projectDetail,
  });

  @override
  List<Object?> get props => [projectDetail, logData];
}

class InvoiceDetailStateLoaded extends InvoiceDetailState {
  const InvoiceDetailStateLoaded({
    required DetailUiModel projectDetail,
  }) : super(projectDetail: projectDetail);

  @override
  List<Object?> get props => [projectDetail, logData];
}

class InvoiceDetailStateError extends InvoiceDetailState {
  final String error;

  const InvoiceDetailStateError({
    required this.error,
    super.projectDetail,
  });

  @override
  List<Object?> get props => [projectDetail, logData, error];
}

class InvoiceLogStateLoading extends InvoiceDetailState {
  const InvoiceLogStateLoading({
    super.projectDetail,
  });

  @override
  List<Object?> get props => [projectDetail, logData];
}

class InvoiceLogStateLoaded extends InvoiceDetailState {
  const InvoiceLogStateLoaded({
    required InvoiceLogUiModel logData,
    super.projectDetail,
  }) : super(logData: logData);

  @override
  List<Object?> get props => [projectDetail, logData];
}

class InvoiceLogStateError extends InvoiceDetailState {
  final String error;

  const InvoiceLogStateError({
    required this.error,
    super.projectDetail,
  });

  @override
  List<Object?> get props => [projectDetail, logData, error];
}
