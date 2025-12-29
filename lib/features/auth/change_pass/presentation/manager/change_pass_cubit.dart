import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/change_pass_model.dart';
import '../../domain/entities/change_pass_entity.dart';
import '../../domain/use_cases/change_pass_usecase.dart';

part 'change_pass_states.dart';
part 'change_pass_cubit.freezed.dart';

class ChangePassCubit extends Cubit<ChangePassStates> {
  ChangePassCubit({required ChangePassUseCase changePassUseCase}) : _changePassUseCase = changePassUseCase, super(const ChangePassStates.initial());

  static ChangePassCubit get(context) => BlocProvider.of(context);

  final ChangePassUseCase _changePassUseCase;

  Future<void> userChangePass(ChangePassModel changePassModel) async {
    emit(const ChangePassStates.loading());

    final changePass = await _changePassUseCase(changePassModel);

    changePass.fold(
          (l) => {
        emit(
          ChangePassStates.error(
            l
          ),
        ),
      },
          (r) => {
        emit(
          ChangePassStates.success(r),
        ),
      },
    );
  }
  String countryCode = "+964";

  var phoneCtrl = BehaviorSubject<String>();
  var passCtrl = BehaviorSubject<String>();
  var passConfirmCtrl = BehaviorSubject<String>();

  void dispose() {
    phoneCtrl.close();
    passCtrl.close();
    passConfirmCtrl.close();
  }

  Stream<String> get phoneStream => phoneCtrl.stream;

  Stream<String> get passStream => passCtrl.stream;

  Stream<String> get passConfirmStream => passConfirmCtrl.stream;

  void validatePhone(String phone) {
    if (phone.isEmpty) {
      phoneCtrl.sink.addError(S.current.pleaseEnterYourPhoneNumber);
    } else if (!phone.isValidPhone()) {
      phoneCtrl.sink.addError(S.current.pleaseEnterAValidPhoneNumber);
    } else {
      phoneCtrl.sink.add(phone);
    }
  }

  Future<void> validatePass(String pass) async {
    if (pass.isEmpty) {
      passCtrl.sink.addError(S.current.pleaseEnterYourNewPassword);
    } else if (pass.length < 8) {
      passCtrl.sink.addError(S.current.passwordMustBeAtLeast8Characters);
    } else {
      passCtrl.sink.add(pass);
    }
  }

  Future<void>  validatePassConfirm(String passConfirm) async {
    if (passConfirm.isEmpty) {
      passConfirmCtrl.sink.addError(S.current.pleaseConfirmYourNewPassword);
    } else if (passConfirm != passCtrl.value) {
      passConfirmCtrl.sink.addError(S.current.passwordsDoesNotMatch);
    } else {
      passConfirmCtrl.sink.add(passConfirm);
    }
  }

  Stream<bool> get validateChangePassBtnStream => Rx.combineLatest(
    [
      phoneStream,
      passStream,
      passConfirmStream,
    ],
        (values) => true,
  );
}
