import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/fcm_model.dart';
import '../../data/models/login_model.dart';
import '../../domain/entities/fcm_entity.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/update_fcm_device_token_use_case.dart';

part 'login_states.dart';

part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit({required LoginUseCase loginUseCase, required UpdateFcmDeviceTokenUseCase updateFcmDeviceTokenUseCase})
      : _loginUseCase = loginUseCase,
        _updateFcmDeviceTokenUseCase = updateFcmDeviceTokenUseCase,
        super(const LoginStates.initial());

  static LoginCubit get(context) => BlocProvider.of(context);

  final LoginUseCase _loginUseCase;

  Future<void> userLogin(LoginModel loginModel) async {
    emit(const LoginStates.loading());

    final result = await _loginUseCase(loginModel);

    result.fold(
      (l) => emit(LoginStates.error(l)),
      (r) => emit(LoginStates.success(r)),
    );
  }

  Future<void> rememberMeService() async {
    final String? email = (await CacheHelper.getData("email")) as String?;
    final String? pass = (await CacheHelper.getData("pass")) as String?;

    userLogin(
      LoginModel(
        phone: email,
        password: pass,
      ),
    );
  }

  // final VerifyResendCodeUseCase verifyResendCodeUseCase;
  //
  // resendCode(String email) async {
  //   final resentOtp = await verifyResendCodeUseCase(email);
  //
  //   resentOtp.fold(
  //         (l) => {
  //       emit(
  //         LoginStates.error(
  //           l,
  //         ),
  //       ),
  //     },
  //         (r) => {},
  //   );
  // }
  bool rememberMe = false;

  String countryCode = "+964";

  var phoneCtrl = BehaviorSubject<String>();
  var passCtrl = BehaviorSubject<String>();

  Stream<String> get phoneStream => phoneCtrl.stream;

  Stream<String> get passStream => passCtrl.stream;

  void validatePhone(String phone) {
    if (phone.isEmpty) {
      phoneCtrl.sink.addError(S.current.pleaseEnterYourPhoneNumber);
    } else if (!phone.isValidPhone()) {
      phoneCtrl.sink.addError(S.current.pleaseEnterAValidPhoneNumber);
    } else {
      phoneCtrl.sink.add(phone);
    }
  }

  void validatePass(String pass) {
    if (pass.isEmpty) {
      passCtrl.sink.addError(S.current.pleaseEnterYourPassword);
    }
    /*else if (pass.length < 8) {
      passCtrl.sink.addError(S.current.passwordMustBeAtLeast8Characters);
    } */
    else {
      passCtrl.sink.add(pass);
    }
  }

  Stream<bool> get validBtnStream => Rx.combineLatest2(
        phoneStream,
        passStream,
        (a, b) => true,
      );

  @override
  Future close() async {
    phoneCtrl.close();
    passCtrl.close();
    super.close();
  }

  final UpdateFcmDeviceTokenUseCase _updateFcmDeviceTokenUseCase;

  Future<void> updateFcmDeviceToken(FcmModel fcmModel) async {

    emit(const LoginStates.loading());

    final result = await _updateFcmDeviceTokenUseCase(fcmModel);

    result.fold(
      (l) => emit(LoginStates.error(l)),
      (r) => emit(LoginStates.tokenUpdateSuccess(r)),
    );
  }
}
