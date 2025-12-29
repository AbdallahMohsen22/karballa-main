import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/verify_account_model.dart';
import '../../domain/entities/verify_account_entity.dart';
import '../../domain/use_cases/resend_code_usecase.dart';
import '../../domain/use_cases/verify_account_usecase.dart';

part 'verify_account_states.dart';

part 'verify_account_cubit.freezed.dart';

class VerifyAccountCubit extends Cubit<VerifyAccountStates> {
  VerifyAccountCubit(
      {required VerifyAccountUseCase verifyAccountUseCase,
      required VerifyResendCodeUseCase resendCodeUseCase})
      : _resendCodeUseCase = resendCodeUseCase,
        _verifyAccountUseCase = verifyAccountUseCase,
        super(const VerifyAccountStates.initial());

  static VerifyAccountCubit get(context) => BlocProvider.of(context);

  final VerifyAccountUseCase _verifyAccountUseCase;

  Future<void> verifyUserAccount(VerifyAccountModel verifyAccountEntity) async {
    emit(const VerifyAccountStates.loading());

    final verify = await _verifyAccountUseCase(verifyAccountEntity);

    verify.fold(
      (l) => emit(VerifyAccountStates.error(l)),
      (r) => emit(VerifyAccountStates.success(r)),
    );
  }

  final VerifyResendCodeUseCase _resendCodeUseCase;

  Future<void> resendCode(VerifyAccountModel verifyAccountEntity) async {
    emit(const VerifyAccountStates.resendCodeLoading());

    final resentOtp = await _resendCodeUseCase(verifyAccountEntity);

    resentOtp.fold(
      (l) => emit(VerifyAccountStates.error(l)),
      (r) => emit(VerifyAccountStates.resendCode(r)),
    );
  }

  var pinCtrl = BehaviorSubject<String>();

  void dispose() {
    pinCtrl.close();
  }

  Stream<String> get pinStream => pinCtrl.stream;

  void validateCode(String code) {
    if (code.isEmpty) {
      pinCtrl.sink.addError(S.current.pleaseEnterTheActivationCode);
    } else {
      pinCtrl.sink.add(code);
    }
  }

  Stream<bool> get validatePinBtnStream => Rx.combineLatest(
        [
          pinStream,
        ],
        (values) => true,
      );
}
