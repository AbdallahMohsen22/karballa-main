import 'package:karballa/features/residential_complexes/domain/entities/residential_complexes_entity.dart';

import '../../features/main/home/domain/entities/categories_entity.dart';
import '../../features/main/home/domain/entities/construction_companies_entity.dart';
import '../../features/main/home/domain/entities/engineering_offices_entity.dart';
import '../../features/main/home/domain/entities/product_types_entity.dart';
import '../../features/real_estate_offices/domain/entities/real_estate_offices_entity.dart';
import '../../features/search/domain/entities/search_entity.dart';
import '../core.dart';

class AuthArgs {
  final String phone;
  final String? otp;

  AuthArgs({required this.phone, this.otp});
}

class BottomNavBarArgs {
  final int index;

  BottomNavBarArgs({required this.index});
}

class SearchArgs {
  final List<SearchPropertyDetailsEntity> searchList;

  SearchArgs({required this.searchList});


}

class AllCategoriesArgs {
  final List<CategoryDetailsEntity> categoryList;

  AllCategoriesArgs({required this.categoryList});

}

class UnitDetailsArgs {
  final UnitDetailsEntity unitDetails;

  UnitDetailsArgs({required this.unitDetails});

}

class ReviewsArgs {
  final List<ReviewsEntity> reviews;
  final num reviewableId;

  ReviewsArgs({required this.reviews, required this.reviewableId});
}

class CategoryUnitsArgs {
  final num categoryId;
  final String categoryName;

  CategoryUnitsArgs({required this.categoryId, required this.categoryName});
}

class ProductTypesArgs {
  final ProductTypeDataEntity type;

  ProductTypesArgs({required this.type});
}

class LegalDivisionsArgs {
  final OfficeDetailsEntity? office;
  final CompanyDetailsEntity? company;

  LegalDivisionsArgs({this.company, this.office});
}

class RealEstateArgs {
  final RealEstateOfficeDetailsEntity? officeDetails;

  RealEstateArgs({ this.officeDetails});
}
class ResidentialComplexesArgs {
  final ResidentialComplexesDetailsEntity? officeDetails;

  ResidentialComplexesArgs({ this.officeDetails});
}

class VideoPlayerArgs{
  final String? videoUrl;

  VideoPlayerArgs({ this.videoUrl});
}