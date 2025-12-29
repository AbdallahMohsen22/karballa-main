import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/forget_pass_model.dart';
import '../../domain/entities/forget_pass_entity.dart';
import '../../domain/use_cases/forget_pass_usecase.dart';

part 'forgot_pass_states.dart';

part 'forgot_pass_cubit.freezed.dart';

class ForgotPassCubit extends Cubit<ForgotPassStates> {
  ForgotPassCubit({required ForgotPassUseCase forgotPassUseCase})
      : _forgotPassUseCase = forgotPassUseCase,
        super(const ForgotPassStates.initial());

  static ForgotPassCubit get(BuildContext context) => BlocProvider.of(context);

  final ForgotPassUseCase _forgotPassUseCase;

  Future<void> userForgotPass(ForgetPassModel forgetPassModel) async {
    emit(const ForgotPassStates.loading());

    final forgotPass = await _forgotPassUseCase(forgetPassModel);

    forgotPass.fold(
      (l) => emit(ForgotPassStates.error(l)),
      (r) => emit(ForgotPassStates.success(r)),
    );
  }

  String countryCode = "+964";

  var phoneCtrl = BehaviorSubject<String>();

  @override
  Future close() async {
    super.close();
    phoneCtrl.close();
  }

  Stream<String> get phoneStream => phoneCtrl.stream;

  void validatePhone(String phone) {
    if (phone.isEmpty) {
      phoneCtrl.sink.addError(S.current.pleaseEnterYourPhoneNumber);
    } else if (!phone.isValidPhone()) {
      phoneCtrl.sink.addError(S.current.pleaseEnterAValidPhoneNumber);
    } else {
      phoneCtrl.sink.add(phone);
    }
  }

  Stream<bool> get validateForgotPassBtn => Rx.combineLatest(
        [phoneStream],
        (values) => true,
      );
}
