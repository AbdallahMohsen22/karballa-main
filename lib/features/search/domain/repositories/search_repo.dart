import 'package:dartz/dartz.dart';

import '../../../../core/core.dart';
import '../../data/models/search_model.dart';
import '../entities/search_entity.dart';

abstract class SearchRepo {
  Future<Either<Failure, SearchEntity>> searchProperty(SearchModel searchModel);
}