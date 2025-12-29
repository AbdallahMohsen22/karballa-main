import 'package:dartz/dartz.dart';
import 'package:karballa/features/main/home/domain/entities/categories_entity.dart';
import 'package:karballa/features/main/home/domain/entities/construction_companies_entity.dart';

import 'package:karballa/features/main/home/domain/entities/engineering_offices_entity.dart';
import 'package:karballa/features/main/home/domain/entities/product_types_entity.dart';
import 'package:karballa/features/main/home/domain/entities/regions_entity.dart';

import '../../../../../core/core.dart';
import '../../domain/repositories/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiClient _homeService;

  HomeRepoImpl({required ApiClient homeService}) : _homeService = homeService;

  @override
  Future<Either<Failure, EngineeringOfficesEntity>> getEngineeringOffices(
      num page) async {
    return await executeAndHandleError(
      () => _homeService.getEngineeringOffices(page),
    );
  }

  @override
  Future<Either<Failure, ConstructionCompaniesEntity>> getConstructionCompanies(
      num page) async {
    return await executeAndHandleError(
      () => _homeService.getConstructionCompanies(page),
    );
  }

  @override
  Future<Either<Failure, CategoriesEntity>> getCategories(num page) async {
    return await executeAndHandleError(
      () => _homeService.getCategories(page),
    );
  }

  @override
  Future<Either<Failure, UnitEntity>> getCategoryUnits(
      UnitModel unitModel) async {
    return await executeAndHandleError(
      () => _homeService.getCategoryUnits(
        AppVars.bearerToken,
        unitModel,
      ),
    );
  }

  @override
  Future<Either<Failure, ProductTypesEntity>> getProductTypes() async {
    return await executeAndHandleError(
      () => _homeService.getProductTypes(),
    );
  }

  @override
  Future<Either<Failure, RegionsEntity>> getRegions() async {
    return await executeAndHandleError(
          () => _homeService.getRegions(),
    );
  }
}
