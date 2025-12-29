import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/core.dart';
import '../../domain/entities/contact_us_entity.dart';
import '../../domain/use_cases/get_contact_data_use_case.dart';

part 'contact_us_state.dart';

part 'contact_us_cubit.freezed.dart';

class ContactUsCubit extends Cubit<ContactUsStates> {
  ContactUsCubit({required GetContactDataUseCase getContactDataUseCase}) : _getContactDataUseCase = getContactDataUseCase, super(const ContactUsStates.initial());

  static ContactUsCubit get(context) => BlocProvider.of(context);

  final GetContactDataUseCase _getContactDataUseCase;

  Future<void> getContactData() async {
    emit(const ContactUsStates.loading());

    final result = await _getContactDataUseCase.getContactData();

    result.fold(
      (l) => emit(ContactUsStates.error(l)),
      (r) => emit(ContactUsStates.success(r)),
    );
  }
}
