import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/core.dart';
import '../../domain/entity/notifications_entity.dart';
import '../../domain/use_case/get_notifications_use_case.dart';

part 'notifications_states.dart';
part 'notifications_cubit.freezed.dart';

class NotificationsCubit extends Cubit<NotificationsStates> {
  NotificationsCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
}) : _getNotificationsUseCase = getNotificationsUseCase ,super(const NotificationsStates.initial());

  static NotificationsCubit get(context) => BlocProvider.of<NotificationsCubit>(context);

  final GetNotificationsUseCase _getNotificationsUseCase;

  Future<void> getNotifications() async {
    emit(const NotificationsStates.loading());

    final result = await _getNotificationsUseCase();

    result.fold(
      (l) => emit(NotificationsStates.error(l)),
      (r) => emit(NotificationsStates.success(r)),
    );
  }
}
