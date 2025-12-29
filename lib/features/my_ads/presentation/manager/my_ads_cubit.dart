import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';

import '../../../../core/core.dart';
import '../../data/models/delete_my_ad_model.dart';
import '../../data/models/status_model.dart';
import '../../domain/entities/delete_my_ad_entity.dart';
import '../../domain/entities/my_ads_entity.dart';
import '../../domain/entities/status_entity.dart';
import '../../domain/use_cases/change_my_ad_status_use_case.dart';
import '../../domain/use_cases/delete_my_ad_use_case.dart';
import '../../domain/use_cases/get_my_ads_use_case.dart';

part 'my_ads_states.dart';

part 'my_ads_cubit.freezed.dart';

class MyAdsCubit extends Cubit<MyAdsStates> {
  MyAdsCubit(
      {required GetMyAdsUseCase getMyAdsUseCase,
      required ChangeMyAdStatusUseCase changeMyAdStatusUseCase,
      required DeleteMyAdUseCase deleteMyAdUseCase})
      : _getMyAdsUseCase = getMyAdsUseCase,
        _changeMyAdStatusUseCase = changeMyAdStatusUseCase,
        _deleteMyAdUseCase = deleteMyAdUseCase,
        super(const MyAdsStates.initial());

  static MyAdsCubit get(BuildContext context) =>
      BlocProvider.of<MyAdsCubit>(context);

  final GetMyAdsUseCase _getMyAdsUseCase;

  Future<void> getMyAds() async {
    emit(const MyAdsStates.loading());

    final result = await _getMyAdsUseCase();

    result.fold(
      (failure) => emit(MyAdsStates.error(failure)),
      (myAds) => emit(MyAdsStates.getSuccess(myAds)),
    );
  }

  final ChangeMyAdStatusUseCase _changeMyAdStatusUseCase;

  Future<void> changeMyAdStatus(StatusModel statusModel) async {
    emit(const MyAdsStates.loading());

    final result = await _changeMyAdStatusUseCase(statusModel);

    result.fold(
      (failure) => emit(MyAdsStates.error(failure)),
      (status) => emit(MyAdsStates.changeStatusSuccess(status)),
    );
  }

  final DeleteMyAdUseCase _deleteMyAdUseCase;

  Future<void> deleteMyAd(DeleteMyAdModel deleteMyAdModel) async {
    emit(const MyAdsStates.loading());

    final result = await _deleteMyAdUseCase(deleteMyAdModel);

    result.fold(
      (failure) => emit(MyAdsStates.error(failure)),
      (deleteMyAd) => emit(MyAdsStates.deleteSuccess(deleteMyAd)),
    );
  }

  String address = "";

  Future<String> getAddressFromLatLng(double latitude, double longitude) async {
    try {
      // Retrieve placemarks from latitude and longitude
      final List<Placemark> placemarks =
      await placemarkFromCoordinates(latitude, longitude);

      // Get the first placemark (usually the most relevant one)
      final Placemark place = placemarks[0];

      // Format the address
      address =
      '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';

      logI('Address: $address');
      return address;
    } catch (e) {
      logE('Error: $e');
      return address;
    }
  }
}
