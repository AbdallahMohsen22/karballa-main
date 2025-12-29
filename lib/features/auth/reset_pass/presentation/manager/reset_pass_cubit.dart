import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/reset_pass_model.dart';
import '../../domain/entities/reset_entity.dart';
import '../../domain/use_cases/resend_code_usecase.dart';
import '../../domain/use_cases/reset_pass_usecase.dart';

part 'reset_pass_states.dart';
part 'reset_pass_cubit.freezed.dart';

class ResetPassCubit extends Cubit<ResetPassStates> {
  ResetPassCubit({required ResetPassUseCase resetPassUseCase, required ResendCodeUseCase resendCodeUseCase}) : _resendCodeUseCase = resendCodeUseCase, _resetPassUseCase = resetPassUseCase, super(const ResetPassStates.initial());

  static ResetPassCubit get(context) => BlocProvider.of(context);

  final ResetPassUseCase _resetPassUseCase;

  Future<void> verifyUserAccount(ResetPassModel resetPassModel) async {
    emit(const ResetPassStates.loading());
    final verify = await _resetPassUseCase(resetPassModel);

    verify.fold((l) {
      emit(
        ResetPassStates.error(
          l
        ),
      );
    }, (r) {
      emit(
        ResetPassStates.success(r),
      );
    });
  }

  final ResendCodeUseCase _resendCodeUseCase;

  Future<void> resendCode(ResetPassModel resetPassModel) async {
    emit(const ResetPassStates.resendCodeLoading());
    final resentOtp = await _resendCodeUseCase(resetPassModel);

    resentOtp.fold(
          (l) => {
        emit(
          ResetPassStates.error(
            l
          ),
        ),
      },
          (r) => {
        emit(
          ResetPassStates.resendCode(r),
        ),
      },
    );
  }

  var pinCtrl = BehaviorSubject<String>();

  @override
  Future close() async {
    pinCtrl.close();
    super.close();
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
