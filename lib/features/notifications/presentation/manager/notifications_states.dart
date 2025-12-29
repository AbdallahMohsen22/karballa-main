part of 'notifications_cubit.dart';

@freezed
class NotificationsStates with _$NotificationsStates {
  const factory NotificationsStates.initial() = _Initial;
  const factory NotificationsStates.loading() = Loading;
  const factory NotificationsStates.success(final NotificationsEntity notifications ) = Success;
  const factory NotificationsStates.error(final Failure failure) = Error;
}
