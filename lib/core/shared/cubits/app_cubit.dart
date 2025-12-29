import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:karballa/features/auth/login/domain/use_cases/update_fcm_device_token_use_case.dart';

import '../../../features/auth/login/data/models/fcm_model.dart';
import '../../../features/auth/login/data/models/login_model.dart';
import '../../../features/auth/login/domain/use_cases/login_use_case.dart';
import '../../core.dart';

part 'app_cubit.freezed.dart';

part 'app_states.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit(
      {required LoginUseCase loginUseCase,
      required UpdateFcmDeviceTokenUseCase updateFcmDeviceTokenUseCase})
      : _loginUseCase = loginUseCase,
        _updateFcmDeviceTokenUseCase = updateFcmDeviceTokenUseCase,
        super(const AppStates.initial());

  static AppCubit get(context) => BlocProvider.of<AppCubit>(context);

  Future<void> checkRememberMe() async {
    emit(const AppStates.loading());

    // Check internet connectivity
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) {
      emit(const AppStates.noInternet());
      return;
    }

    // Access shared preferences to check for saved credentials

    final savedEmail = await CacheHelper.getSecuredString("phone") ?? "";
    final savedPassword = await CacheHelper.getSecuredString("pass") ?? "";

    if (savedEmail == "" || savedPassword == "") {
      emit(const AppStates.onboarding());
    } else {
      final bool isLoggedIn = await loginWithSavedCredentials(
          savedEmail.toString(), savedPassword.toString());
      if (isLoggedIn) {
        emit(const AppStates.loggedIn());
      } else {
        emit(const AppStates.onboarding());
      }
    }
  }

  final LoginUseCase _loginUseCase;
  final UpdateFcmDeviceTokenUseCase _updateFcmDeviceTokenUseCase;

  Future<bool> loginWithSavedCredentials(String phone, String password) async {
    final loginModel = LoginModel(phone: phone, password: password);

    final result = await _loginUseCase(loginModel);

    return result.fold((failure) => false, (loginEntity) {
      if (loginEntity.userData == null) {
        logW(loginEntity.userData);
        return false;
      }
      UserDataUtils.setInstance(loginEntity.userData!);
      AppVars.userToken = loginEntity.userData!.accessToken;
      logW(loginEntity.userData);
      _updateFcmDeviceTokenUseCase(FcmModel(fcmDeviceToken: AppVars.fcmToken));
      return true;
    });
  }
}
