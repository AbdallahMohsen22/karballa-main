import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:karballa/features/main/home/domain/use_cases/get_category_units_use_case.dart';

import '../../../../../../core/core.dart';

part 'unit_states.dart';

part 'unit_cubit.freezed.dart';

class UnitCubit extends Cubit<UnitStates> {
  UnitCubit({required GetCategoryUnitsUseCase getCategoryUnitsUseCase})
      : _getCategoryProductsUseCase = getCategoryUnitsUseCase,
        super(const UnitStates.initial());

  static UnitCubit get(BuildContext context) =>
      BlocProvider.of<UnitCubit>(context);

  final GetCategoryUnitsUseCase _getCategoryProductsUseCase;
  final int _currentPage = 1;
  final bool _hasReachedMax = false;
  UnitEntity? _unitEntity;

  Future<void> getCategoryProducts({required int page, num? categoryId,num? regionId, num? typeId}) async {
    // Reset pagination if fetching a new category
    if ( page== 1) {// Clear previous category data
      emit(const UnitStates.loading());
    }else{
      emit(const UnitStates.paginationLoading());

    }

    final result = await _getCategoryProductsUseCase(
      UnitModel(
        productTypeId: typeId == -1 ? null : typeId,
        regionId: regionId == -1 ? null : regionId,
        categoryId: categoryId == -1 ? null : categoryId,
        page: page,
      ),
    );


    result.fold(
          (failure) =>  page== 1? emit(UnitStates.error(failure)):emit(UnitStates.paginationError(failure)),
          (newUnitEntity) {


        emit(UnitStates.success(
          _unitEntity ?? newUnitEntity,
          _currentPage,
        ));
      },
    );
  }

  Future<void> loadMoreUnits({num? categoryId}) async {
    if (_hasReachedMax) return;


    final result = await _getCategoryProductsUseCase(UnitModel(
      categoryId: categoryId,
      page: _currentPage,
    ),);

    result.fold(
          (failure) => emit(UnitStates.error(failure)),
          (newUnitEntity) {
        emit(UnitStates.success(
          newUnitEntity,
          _currentPage,
          hasReachedMax: _hasReachedMax,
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
