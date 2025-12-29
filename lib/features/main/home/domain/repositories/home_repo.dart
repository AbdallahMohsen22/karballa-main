import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/categories_entity.dart';
import '../entities/construction_companies_entity.dart';
import '../entities/engineering_offices_entity.dart';
import '../entities/product_types_entity.dart';
import '../entities/regions_entity.dart';

abstract class HomeRepo {
 Future<Either<Failure, ProductTypesEntity>> getProductTypes();
 Future<Either<Failure, RegionsEntity>> getRegions();
 Future<Either<Failure, EngineeringOfficesEntity>> getEngineeringOffices(num page);
 Future<Either<Failure, ConstructionCompaniesEntity>> getConstructionCompanies(num page);
 Future<Either<Failure, CategoriesEntity>> getCategories(num page);
 Future<Either<Failure, UnitEntity>> getCategoryUnits(UnitModel unitModel);
}