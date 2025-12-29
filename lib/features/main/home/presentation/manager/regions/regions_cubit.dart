import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../core/core.dart';
import '../../../domain/entities/regions_entity.dart';
import '../../../domain/use_cases/get_regions_use_case.dart';

part 'regions_states.dart';
part 'regions_cubit.freezed.dart';

class RegionsCubit extends Cubit<RegionsStates> {
  RegionsCubit({
    required GetRegionsUseCase getRegionsUseCase,
}) :  _getRegionsUseCase = getRegionsUseCase, super(const RegionsStates.initial());


  num selectedRegionId = 1;
  RegionDataEntity? selectedRegion ;
  TextEditingController searchController = TextEditingController();
  static RegionsCubit get(context) => BlocProvider.of(context);

  final GetRegionsUseCase _getRegionsUseCase;

  Future<void> getRegions() async {
    emit(const RegionsStates.loading());

    final result = await _getRegionsUseCase();

    result.fold(
      (failure) => emit(RegionsStates.error(failure)),
      (regionsEntity) => emit(RegionsStates.success(regionsEntity)),
    );
  }
}

