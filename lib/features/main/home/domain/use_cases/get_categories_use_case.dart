import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/categories_entity.dart';
import '../repositories/home_repo.dart';

class GetCategoriesUseCase {
  final HomeRepo _homeRepo;

  GetCategoriesUseCase({required HomeRepo homeRepo}) : _homeRepo = homeRepo;

  Future<Either<Failure, CategoriesEntity>> call(num page) async => await _homeRepo.getCategories(page);

}