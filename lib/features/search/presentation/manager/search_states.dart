part of 'search_cubit.dart';

@freezed
class SearchStates with _$SearchStates {
  const factory SearchStates.initial() = _Initial;
  const factory SearchStates.loading() = Loading;
  const factory SearchStates.success(final SearchEntity search) = Success;
  const factory SearchStates.error(final Failure failure) = Error;
}
