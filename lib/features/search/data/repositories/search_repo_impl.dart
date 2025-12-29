import 'package:dartz/dartz.dart';
import 'package:karballa/core/core.dart';
import 'package:karballa/features/search/data/models/search_model.dart';
import 'package:karballa/features/search/domain/entities/search_entity.dart';

import '../../domain/repositories/search_repo.dart';

class SearchRepoImpl implements SearchRepo {
  final ApiClient _searchService;

  SearchRepoImpl({required ApiClient searchService})
      : _searchService = searchService;

  @override
  Future<Either<Failure, SearchEntity>> searchProperty(
      SearchModel searchModel) async {
    return await executeAndHandleError(
      () => _searchService.searchProperty(
        AppVars.bearerToken,
        searchModel,
      ),
    );
  }
}
