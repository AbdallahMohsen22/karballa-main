import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';

import '../../../../core/core.dart';
import '../../domain/use_cases/get_products_by_type_use_case.dart';

part 'product_types_states.dart';
part 'product_types_cubit.freezed.dart';

class ProductTypesCubit extends Cubit<ProductTypesStates> {
  ProductTypesCubit({required GetProductsByTypeUseCase getProductsByTypeUseCase}) :  _getProductsByTypeUseCase = getProductsByTypeUseCase, super(const ProductTypesStates.initial());

  static ProductTypesCubit get(context) => BlocProvider.of(context);

  final GetProductsByTypeUseCase _getProductsByTypeUseCase;
  int _currentPage = 1;
  bool _hasReachedMax = false;
  UnitEntity? _unitEntity;

  Future<void> getProductsByType(num type ) async {
    // Reset pagination if fetching a new category
    if (_unitEntity == null || _unitEntity!.data == null || _unitEntity!.data!.unitDetails == null ||
        (_unitEntity!.data!.unitDetails!.isNotEmpty)) {
      _currentPage = 1; // Reset page when category changes
      _hasReachedMax = false;
      _unitEntity = null; // Clear previous category data
      emit(const ProductTypesStates.loading());
    }

    if (_hasReachedMax) return;

    final result = await _getProductsByTypeUseCase(UnitModel(
      productTypeId: type,
      page: _currentPage,
    ),);

    result.fold(
          (failure) => emit(ProductTypesStates.error(failure)),
          (newUnitEntity) {
        if (newUnitEntity.data?.unitDetails?.isEmpty ?? true) {
          _hasReachedMax = true;
        } else {
          _unitEntity = newUnitEntity;
          _currentPage++;
        }
        logI('Current Page: $_currentPage & Has Reached Max: $_hasReachedMax');
        emit(ProductTypesStates.success(
          _unitEntity ?? newUnitEntity,
          _currentPage,
          hasReachedMax: _hasReachedMax,
        ));
      },
    );
  }

  Future<void> loadMoreUnits(num type) async {
    if (_hasReachedMax) return;

    final result = await _getProductsByTypeUseCase(UnitModel(
      productTypeId: type,
      page: _currentPage,
    ),);

    result.fold(
          (failure) => emit(ProductTypesStates.error(failure)),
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

          _currentPage++;

        }
        logI('Current Page: $_currentPage');
        logI('Current Page: $_currentPage & Has Reached Max: $_hasReachedMax');
        emit(ProductTypesStates.success(
          _unitEntity ?? newUnitEntity,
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
