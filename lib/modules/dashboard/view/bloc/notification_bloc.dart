import 'package:dire_di_flutter/dire_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hk_circle/app_module.dire_di.dart';

import 'notification_event.dart';
import 'notification_state.dart';

@Repository()
class NotificationBloc extends Bloc<NotificationEvent, NotificationState>
    with DiCore, DiMixin {
  NotificationBloc() : super(const NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<RefreshNotifications>(_onRefreshNotifications);
  }

  Future<void> _onLoadNotifications(
    LoadNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    emit(const NotificationLoading());

    try {
      final notifications = await getNotificationsUsecase.call();
      emit(NotificationSuccess(notifications: notifications));
    } catch (e) {
      emit(NotificationError(message: e.toString()));
    }
  }

  Future<void> _onRefreshNotifications(
    RefreshNotifications event,
    Emitter<NotificationState> emit,
  ) async {
    // Show refreshing state if we have previous data
    if (state is NotificationSuccess) {
      final currentNotifications = (state as NotificationSuccess).notifications;
      emit(NotificationRefreshing(notifications: currentNotifications));
    } else {
      emit(const NotificationLoading());
    }

    try {
      final notifications = await getNotificationsUsecase.call();
      emit(NotificationSuccess(notifications: notifications));
    } catch (e) {
      emit(NotificationError(message: e.toString()));
    }
  }
}
