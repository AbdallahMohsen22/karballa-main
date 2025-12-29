import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/search_model.dart';
import '../entities/search_entity.dart';
import '../repositories/search_repo.dart';

class SearchPropertyUseCase {
  final SearchRepo _searchRepo;

  SearchPropertyUseCase({required SearchRepo searchRepo}) : _searchRepo = searchRepo;

  Future<Either<Failure, SearchEntity>> call(SearchModel searchModel) async => await _searchRepo.searchProperty(searchModel);
}