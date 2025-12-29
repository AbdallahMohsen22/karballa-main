import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:karballa/features/real_estate_offices/domain/use_cases/get_office_units_use_case.dart';

import '../../../../core/core.dart';
import '../../domain/entities/real_estate_offices_entity.dart';
import '../../domain/use_cases/get_real_estate_offices_use_case.dart';

part 'real_estate_states.dart';

part 'real_estate_cubit.freezed.dart';

class RealEstateCubit extends Cubit<RealEstateStates> {
  RealEstateCubit(
      {required GetRealEstateOfficesUseCase getRealEstateOfficesUseCase,
      required GetOfficeUnitsUseCase getOfficeUnitsUseCase})
      : _getRealEstateOfficesUseCase = getRealEstateOfficesUseCase,
        _getOfficeUnitsUseCase = getOfficeUnitsUseCase,
        super(
          const RealEstateStates.initial(),
        );

  static RealEstateCubit get(BuildContext context) =>
      BlocProvider.of<RealEstateCubit>(context);

  final GetRealEstateOfficesUseCase _getRealEstateOfficesUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  RealEstateOfficesEntity? _realEstatesOfficesEntity;

  Future<void> getRealEstateOffices() async {
    if (_hasReachedMax) return;

    emit(const RealEstateStates.loading());

    final result = await _getRealEstateOfficesUseCase(_currentPage);

    result.fold(
      (failure) => emit(RealEstateStates.error(failure)),
      (newOfficesEntity) {
        if (newOfficesEntity.data?.officesList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _realEstatesOfficesEntity = newOfficesEntity;
          _currentPage++;
        }
        emit(RealEstateStates.success(
          newOfficesEntity,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreCategories() async {
    if (_hasReachedMax) return;

    final result = await _getRealEstateOfficesUseCase(_currentPage);

    result.fold(
      (failure) => emit(RealEstateStates.error(failure)),
      (newOfficesEntity) {
        if (newOfficesEntity.data?.officesList?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedOfficeList = [
            ..._realEstatesOfficesEntity!.data!.officesList!,
            ...newOfficesEntity.data!.officesList!,
          ];

          _realEstatesOfficesEntity = RealEstateOfficesEntity(
            page: newOfficesEntity.page,
            success: newOfficesEntity.success,
            message: newOfficesEntity.message,
            data: RealEstateOfficesDataEntity(
              officesList: updatedOfficeList,
            ),
          );

          _currentPage++;
        }
        emit(RealEstateStates.success(
          _realEstatesOfficesEntity!,
          _currentPage,
          _hasReachedMax,
        ));
      },
    );
  }

  final GetOfficeUnitsUseCase _getOfficeUnitsUseCase;
  UnitEntity? _unitEntity;
  int _currentUnitsPage = 1;

  Future<void> getOfficeUnits(num officeId) async {
    // Reset pagination if fetching a new category
    if (_unitEntity == null ||
        _unitEntity!.data == null ||
        _unitEntity!.data!.unitDetails == null ||
        (_unitEntity!.data!.unitDetails!.isNotEmpty)) {
      _currentUnitsPage = 1; // Reset page when category changes
      _hasReachedMax = false;
      _unitEntity = null; // Clear previous category data
      emit(const RealEstateStates.loading());
    }

    if (_hasReachedMax) return;

    final result = await _getOfficeUnitsUseCase(
      officeId,
      _currentUnitsPage,
    );

    result.fold(
      (failure) => emit(RealEstateStates.error(failure)),
      (newUnitEntity) {
        if (newUnitEntity.data?.unitDetails?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _unitEntity = newUnitEntity;
          _currentUnitsPage++;
        }
        logI('Current Page: $_currentUnitsPage & Has Reached Max: $_hasReachedMax');
        emit(RealEstateStates.unitSuccess(
          _unitEntity ?? newUnitEntity,
          _currentUnitsPage,
          _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreUnits(num officeId) async {
    if (_hasReachedMax) return;

    final result = await _getOfficeUnitsUseCase(
      officeId,
      _currentUnitsPage,
    );

    result.fold(
      (failure) => emit(RealEstateStates.error(failure)),
      (newUnitEntity) {
        if (newUnitEntity.data?.unitDetails?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          // Append new categories to the existing list
          final updatedUnitList = [
            ..._unitEntity!.data!.unitDetails!,
            ...newUnitEntity.data!.unitDetails!,
          ];

          _unitEntity = UnitEntity(
            page: newUnitEntity.page,
            success: newUnitEntity.success,
            message: newUnitEntity.message,
            data: UnitDataEntity(
              unitDetails: updatedUnitList,
            ),
          );

          _currentUnitsPage++;
        }
        logI('Current Page: $_currentUnitsPage');
        logI('Current Page: $_currentUnitsPage & Has Reached Max: $_hasReachedMax');
        emit(RealEstateStates.unitSuccess(
          _unitEntity ?? newUnitEntity,
          _currentUnitsPage,
          _hasReachedMax,
        ));
      },
    );
  }

  String address = "";

  Future<String> getAddressFromLatLng(num latitude, num longitude) async {
    try {
      // Convert to double
      final double lat = latitude.toDouble();
      final double lng = longitude.toDouble();

      // Retrieve placemarks from latitude and longitude
      final List<Placemark> placemarks =
      await placemarkFromCoordinates(lat, lng);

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
