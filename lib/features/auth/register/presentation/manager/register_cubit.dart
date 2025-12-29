// ignore_for_file: avoid_dynamic_calls

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/check_registered_email_model.dart';
import '../../data/models/register_model.dart';
import '../../domain/entities/check_registered_email_entity.dart';
import '../../domain/entities/register_entity.dart';
import '../../domain/use_cases/check_registered_email_use_case.dart';
import '../../domain/use_cases/register_usecase.dart';

part 'register_states.dart';

part 'register_cubit.freezed.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit(
      {required RegisterUseCase registerUseCase,
      required CheckRegisteredEmailUseCase checkRegisteredEmailUseCase})
      : _checkRegisteredEmailUseCase = checkRegisteredEmailUseCase, _registerUseCase = registerUseCase, super(const RegisterStates.initial());

  static RegisterCubit get(context) => BlocProvider.of(context);

  final RegisterUseCase _registerUseCase;

  Future<void> userRegister(RegisterModel registerModel) async {
    emit(const RegisterStates.loading());
    final register = await _registerUseCase(registerModel);

    register.fold(
      (l) {
        emit(
          RegisterStates.error(
            l,
          ),
        );
      },
      (r) {
        emit(
          RegisterStates.success(r),
        );
      },
    );
  }

  final CheckRegisteredEmailUseCase _checkRegisteredEmailUseCase;

   Future<void> checkEmail(CheckRegisteredEmailModel checkRegisteredEmailModel) async {
    final checkEmail =
        await _checkRegisteredEmailUseCase(checkRegisteredEmailModel);
    checkEmail.fold(
      (l) {
        emit(
          RegisterStates.error(
            l,
          ),
        );
      },
      (r) {
        emit(
          RegisterStates.checkSuccess(r),
        );
        r.status == 0
            ? phoneCtrl.sink.addError(S.current.phoneNumberAlreadyRegistered)
            : phoneCtrl.sink.add(checkRegisteredEmailModel.email!);
      },
    );
  }

  final firstNameCtrl = BehaviorSubject<String>();
  final lastNameCtrl = BehaviorSubject<String>();
  final officeNameCtrl = BehaviorSubject<String>();
  final officeAddressCtrl = BehaviorSubject<String>();
  final phoneCtrl = BehaviorSubject<String>();
  final passCtrl = BehaviorSubject<String>();
  final passConfCtrl = BehaviorSubject<String>();

  @override
  Future close() async {
    firstNameCtrl.close();
    lastNameCtrl.close();
    officeNameCtrl.close();
    officeAddressCtrl.close();
    phoneCtrl.close();
    passCtrl.close();
    passConfCtrl.close();
    super.close();
  }

  Stream<String> get firstNameStream => firstNameCtrl.stream;
  Stream<String> get lastNameStream => lastNameCtrl.stream;
  Stream<String> get officeNameStream => officeNameCtrl.stream;
  Stream<String> get officeAddressStream => officeAddressCtrl.stream;
  Stream<String> get phoneStream => phoneCtrl.stream;
  Stream<String> get passStream => passCtrl.stream;
  Stream<String> get passConfStream => passConfCtrl.stream;

  Future<void> validateFirstName(String firstName) async {
    if (firstName.isEmpty) {
      firstNameCtrl.sink.addError(S.current.pleaseEnterYourFirstName);
    } else {
      firstNameCtrl.sink.add(firstName);
    }
  }

  Future<void> validateLastName(String lastName) async {
    if (lastName.isEmpty) {
      lastNameCtrl.sink.addError(S.current.pleaseEnterYourLastName);
    } else {
      lastNameCtrl.sink.add(lastName);
    }
  }

  Future<void> validateOfficeName(String officeName) async {
    if (officeName.isEmpty) {
      officeNameCtrl.sink.addError("Please enter office name");
    } else {
      officeNameCtrl.sink.add(officeName);
    }
  }

  Future<void> validateOfficeAddress(String officeAddress) async {
    if (officeAddress.isEmpty) {
      officeAddressCtrl.sink.addError(S.current.pleaseEnterYourLastName);
    } else {
      officeAddressCtrl.sink.add(officeAddress);
    }
  }

  String countryCode = "+964";

  Future<void> validatePhone(String phone) async {
    if (phone.isEmpty) {
      phoneCtrl.sink.addError(S.current.pleaseEnterYourPhoneNumber);
    } else if (!phone.isValidPhone()) {
      phoneCtrl.sink.addError(S.current.pleaseEnterAValidPhoneNumber);
    } else {
      phoneCtrl.sink.add(phone);
    }
  }

  /*var debouncer = Debouncer(
    const Duration(milliseconds: 1000),
  );

  Future<void> validateEmail(String email) async {
    if (email.isEmpty) {
      emailCtrl.sink.addError(S.current.pleaseEnterYourEmail);
    } else if (!email.isValidEmail()) {
      emailCtrl.sink.addError(S.current.pleaseEnterAValidEmail);
    } else {
      emailCtrl.sink.add(email);
      debouncer.call(() {
        checkEmail(CheckRegisteredEmailModel(
          email: email,
        ));
      });
    }
  }*/

  Future<void> validatePass(String pass) async {
    if (pass.isEmpty) {
      passCtrl.sink.addError(S.current.pleaseEnterYourPassword);
    } else if (pass.length < 8) {
      passCtrl.sink.addError(S.current.passwordMustBeAtLeast8Characters);
    } else {
      passCtrl.sink.add(pass);
    }
  }

  Future<void> validatePassConfirm(String passConfirm) async {
    if (passConfirm.isEmpty) {
      passConfCtrl.sink.addError(S.current.pleaseConfirmYourPassword);
    } else if (passConfirm != passCtrl.value) {
      passConfCtrl.sink.addError(S.current.passwordsDoNotMatch);
    } else {
      passConfCtrl.sink.add(passConfirm);
    }
  }

  Stream<bool> get registerBtnStream => Rx.combineLatest5(
        firstNameStream,
        lastNameStream,
        // emailStream,
        phoneStream,
        passStream,
        passConfStream,
        (a, b, c, d, e ) => true,
      );

  Stream<bool> get officeRegisterBtnStream => Rx.combineLatest5(
        officeNameStream,
        officeAddressStream,
        // emailStream,
        phoneStream,
        passStream,
        passConfStream,
        (a, b, c, d, e ) => true,
      );

  void displayErrors(Map<String, dynamic> errors, BuildContext context) {
    errors.forEach((key, value) {
      final String errorMessage = value.join("\n");
      context.defaultSnackBar(
        title: key,
        description: errorMessage,
        type: ToastificationType.error,
      );
    });
  }
}
