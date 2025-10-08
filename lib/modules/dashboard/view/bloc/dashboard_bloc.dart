import 'package:dire_di_flutter/dire_di.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';
import 'package:hk_circle/modules/dashboard/data/models/park_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/data/models/post_invoice_list_request.dart';
import 'package:hk_circle/modules/dashboard/view/bloc/filter_event.dart';
import 'package:hk_circle/modules/dashboard/view/models/approval_by_role_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_list_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/park_invoice_summary_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/post_invoice_list_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_project_ui_model.dart';
import 'package:hk_circle/modules/dashboard/view/models/recap_invoice_ui_model.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../gen/strings.dart';
import '../models/user_profile_ui_model.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@Controller()
class DashboardBloc extends Bloc<DashboardEvent, DashboardState>
    with DiCore, DiMixin {
  DashboardBloc() : super(const DashboardInitial()) {
    on<DashboardInitialized>(_onDashboardInitialized);
    on<DashboardTabChanged>(_onDashboardTabChanged);
    on<DashboardGetProfile>(_onDashboardGetProfile);
    on<DashboardGetRecapInvoice>(_onDashboardGetRecapInvoice);
    on<DashboardGetApprovalByRole>(_onDashboardGetApprovalByRole);
    on<DashboardGetRecapInvoiceProject>(_onDashboardGetRecapInvoiceProject);
    on<DashboardGetParkInvoiceSummary>(_onDashboardGetParkInvoiceSummary);
    on<DashboardGetParkInvoiceList>(_onDashboardGetParkInvoiceList);
    on<DashboardGetPostInvoiceSummary>(_onDashboardGetPostInvoiceSummary);
    on<DashboardGetPostInvoiceList>(_onDashboardGetPostInvoiceList);
  }

  Future<void> _onDashboardInitialized(
    DashboardInitialized event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      DashboardTabUpdated(tabIndex: 0, title: t.strings.dashboard.title.home),
    );
    add(DashboardGetProfile());
    add(DashboardGetRecapInvoice());
    add(DashboardGetApprovalByRole());
    add(DashboardGetRecapInvoiceProject());
  }

  Future<void> _onDashboardGetProfile(
    DashboardGetProfile event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final userProfile = await getUserProfileUseCase.call();
      final dataCardView = UserProfileUiModel.fromModel(userProfile);
      emit(
        state.toUpdated(userProfile: dataCardView),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardGetRecapInvoice(
    DashboardGetRecapInvoice event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final recapInvoice = await getRecapInvoiceUseCase.call();
      final data = RecapInvoiceUiModel.fromModel(recapInvoice);
      emit(
        state.toUpdated(recapInvoice: data),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardGetApprovalByRole(
    DashboardGetApprovalByRole event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final approvalByRole = await getApprovalByRoleUseCase.call();
      final data = ApprovalByRoleUIModel.fromModel(approvalByRole);
      emit(
        state.toUpdated(approvalByRole: data),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardGetRecapInvoiceProject(
    DashboardGetRecapInvoiceProject event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final recapInvoiceProject = await getRecapInvoiceProjectUseCase.call(
        searchQuery: event.searchQuery,
        division: event.division,
      );
      final data = RecapInvoiceProjectUiModel.fromModel(recapInvoiceProject);
      emit(
        state.toUpdated(recapInvoiceProject: data),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardTabChanged(
    DashboardTabChanged event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      filterBloc.add(ClearAllFilters());
      Future.delayed(Duration.zero);
      emit(
        state.toUpdated(
          tabIndex: event.tabIndex,
          title: switch (event.tabIndex) {
            0 => t.strings.dashboard.title.home,
            1 => t.strings.dashboard.title.project,
            2 => t.strings.dashboard.title.parkInvoice,
            3 => t.strings.dashboard.title.postInvoice,
            4 => t.strings.dashboard.title.notification,
            _ => t.strings.dashboard.title.home,
          },
        ),
      );
    } catch (error) {
      emit(
        state.toError(error: error.toString()),
      );
    }
  }

  Future<void> _onDashboardGetParkInvoiceSummary(
    DashboardGetParkInvoiceSummary event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final parkInvoiceSummary =
          await getParkInvoiceSummaryUseCase.call(event.type);
      final data = ParkInvoiceSummaryUiModel.fromModel(parkInvoiceSummary);
      emit(
        state.toUpdated(parkInvoiceSummary: data),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardGetParkInvoiceList(
    DashboardGetParkInvoiceList event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final parkInvoiceList =
          await getParkInvoiceListUsecase.call(event.id, event.request);
      final data =
          ParkInvoiceListUiModel.fromModel(parkInvoiceList, event.request.page);

      if (event.isLoadMore && state.parkInvoiceList != null) {
        final existingData = state.parkInvoiceList!.data;
        final newData = [...existingData, ...data.data];
        final combinedData = data.copyWith(data: newData);

        emit(
          state.toUpdated(parkInvoiceList: combinedData),
        );
      } else {
        emit(
          state.toUpdated(parkInvoiceList: data),
        );
      }
    } catch (error) {
      Sentry.captureException(error);
      if (event.isLoadMore) {
        return;
      }
      emit(
        state.toError(error: error.toString()),
      );
    }
  }

  Future<void> _onDashboardGetPostInvoiceSummary(
    DashboardGetPostInvoiceSummary event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final postInvoiceSummary = await getPostInvoiceSummaryUsecase.call();
      final data = PostInvoiceSummaryUiModel.fromModel(postInvoiceSummary);
      emit(
        state.toUpdated(postInvoiceSummary: data),
      );
    } catch (error) {
      Sentry.captureException(error);
    }
  }

  Future<void> _onDashboardGetPostInvoiceList(
    DashboardGetPostInvoiceList event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final postInvoiceList =
          await getPostInvoiceListUsecase.call(event.request);
      final data =
          PostInvoiceListUiModel.fromModel(postInvoiceList, event.request.page);

      if (event.isLoadMore && state.postInvoiceList != null) {
        final existingData = state.postInvoiceList!.data;
        final newData = [...existingData, ...data.data];
        final combinedData = data.copyWith(data: newData);

        emit(
          state.toUpdated(postInvoiceList: combinedData),
        );
      } else {
        emit(
          state.toUpdated(postInvoiceList: data),
        );
      }
    } catch (error) {
      Sentry.captureException(error);
      if (event.isLoadMore) {
        return;
      }
      emit(
        state.toError(error: error.toString()),
      );
    }
  }
}
