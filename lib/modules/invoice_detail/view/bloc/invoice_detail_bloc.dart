import 'package:dire_di_flutter/dire_di.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/invoice_log_ui_model.dart';

part 'invoice_detail_event.dart';
part 'invoice_detail_state.dart';

@Controller()
class InvoiceDetailBloc extends Bloc<InvoiceDetailEvent, InvoiceDetailState>
    with DiCore, DiMixin {
  InvoiceDetailBloc() : super(const InvoiceDetailStateInitial()) {
    on<InvoiceDetailInitialized>(_onInvoiceDetailInitialized);
    on<InvoiceLogRequested>(_onInvoiceLogRequested);
  }

  Future<void> _onInvoiceDetailInitialized(
    InvoiceDetailInitialized event,
    Emitter<InvoiceDetailState> emit,
  ) async {
    try {
      emit(const InvoiceDetailStateLoading());
      final projectDetail =
          await getProjectDetailUseCase(event.projectId, event.type);
      final documents = await getDocumentsUsecase(event.projectId, event.type);
      final projectDetailUiModel = DetailUiModel.fromModel(
        projectDetail,
        documents,
      );
      emit(InvoiceDetailStateLoaded(projectDetail: projectDetailUiModel));
    } catch (error) {
      emit(InvoiceDetailStateError(error: error.toString()));
    }
  }

  Future<void> _onInvoiceLogRequested(
    InvoiceLogRequested event,
    Emitter<InvoiceDetailState> emit,
  ) async {
    try {
      emit(state.toLogLoading());

      final logData = await getInvoiceLogUsecase(event.projectId, event.type);
      final logUiModel = InvoiceLogUiModel.fromModel(logData);
      emit(state.toLogLoaded(logData: logUiModel));
    } catch (error) {
      emit(state.toLogError(error: error.toString()));
    }
  }
}
