import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:karballa/features/unit_details/domain/use_cases/get_product_details_use_case.dart';

import '../../../../core/core.dart';
import '../../domain/entities/Product_details_entity.dart';
import '../../domain/use_cases/increase_share_number_use_case.dart';

part 'product_details_states.dart';

part 'product_details_cubit.freezed.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsStates> {
  ProductDetailsCubit(
      {required GetProductDetailsUseCase getProductDetailsUseCase, required IncreaseShareNumberUseCase increaseShareNumberUseCase})
      : _getProductDetailsUseCase = getProductDetailsUseCase,
        _increaseShareNumberUseCase = increaseShareNumberUseCase,
        super(const ProductDetailsStates.initial());

  static ProductDetailsCubit get(BuildContext context) =>
      BlocProvider.of<ProductDetailsCubit>(context);

  final GetProductDetailsUseCase _getProductDetailsUseCase;

  Future<void> getProductDetails(num id) async {
    emit(const ProductDetailsStates.loading());

    final result = await _getProductDetailsUseCase.getProductDetails(id);

    result.fold(
      (l) => emit(ProductDetailsStates.error(l)),
      (r) => emit(ProductDetailsStates.success(r)),
    );
  }

  final IncreaseShareNumberUseCase _increaseShareNumberUseCase;

  Future<void> increaseShareNumber(num id) async {

    final result = await _increaseShareNumberUseCase.increaseShareNumber(id);

    result.fold(
      (l) => emit(ProductDetailsStates.error(l)),
      (r) => emit(ProductDetailsStates.increaseSharesSuccess(r)),
    );
  }
}
