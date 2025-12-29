import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../core/core.dart';
import '../../data/models/search_model.dart';
import '../../domain/entities/search_entity.dart';
import '../../domain/use_cases/search_property_use_case.dart';

part 'search_states.dart';

part 'search_cubit.freezed.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit({required SearchPropertyUseCase searchPropertyUseCase})
      : _searchPropertyUseCase = searchPropertyUseCase,
        super(const SearchStates.initial());

  static SearchCubit get(BuildContext context) => BlocProvider.of(context);

  final SearchPropertyUseCase _searchPropertyUseCase;

  Future<void> searchProperty(SearchModel searchModel) async {
    emit(const SearchStates.loading());

    final result = await _searchPropertyUseCase(searchModel);

    result.fold(
      (l) => emit(SearchStates.error(l)),
      (r) => emit(SearchStates.success(r)),
    );
  }

  final searchCtrl = BehaviorSubject<String>();

  Stream<String> get searchStream => searchCtrl.stream;

  final debouncer =
      Debouncer(const Duration(milliseconds: 500), milliseconds: 500);

  void search(String searchQuery) {
    if (searchQuery.isEmpty) {
      searchCtrl.sink.addError("Search query can't be empty");
    } else {
      searchCtrl.sink.add(searchQuery);
    }
  }

  @override
  Future<void> close() {
    searchCtrl.close();
    return super.close();
  }
}
