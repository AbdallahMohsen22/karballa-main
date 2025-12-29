import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/product_types_entity.dart';
import '../../../domain/use_cases/get_product_types_use_case.dart';

part 'product_rent_types_states.dart';

part 'product_rent_types_cubit.freezed.dart';

class ProductRentTypesCubit extends Cubit<ProductRentTypesStates> {
  ProductRentTypesCubit({required GetProductTypesUseCase getProductTypesUseCase})
      : _getProductTypesUseCase = getProductTypesUseCase,
        super(const ProductRentTypesStates.initial());

  static ProductRentTypesCubit get(BuildContext context) =>
      BlocProvider.of<ProductRentTypesCubit>(context);

  final GetProductTypesUseCase _getProductTypesUseCase;

  List<ProductTypeDataEntity>? productTypes = [];
  Future<void> getProductTypes() async {
    emit(const ProductRentTypesStates.loading());

    final result = await _getProductTypesUseCase();

    result.fold(
      (l) => emit(ProductRentTypesStates.error(l)),
      (r) => emit(ProductRentTypesStates.success(r)),
    );
  }
}
