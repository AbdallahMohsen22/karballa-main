import 'package:equatable/equatable.dart';

class CategoriesEntity extends Equatable {
  final num? page;
  final bool? success;
  final String? message;
  final DataEntity? data;

  const CategoriesEntity({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [page, success, message, data,];

}

class DataEntity extends Equatable {
  final List<CategoryDetailsEntity>? categoryList;

  const DataEntity({
    this.categoryList,
  });

  @override
  List<Object?> get props => [categoryList];
}

class CategoryDetailsEntity extends Equatable {
  final num? id;
  final String? nameAr;
  final String? nameEn;
  final String? image;
  final String? descriptionAr;
  final String? descriptionEn;

  const CategoryDetailsEntity({
    this.id,
    this.nameAr,
    this.nameEn,
    this.image,
    this.descriptionAr,
    this.descriptionEn,
  });

  @override
  List<Object?> get props =>
      [id, nameAr, nameEn, image, descriptionAr, descriptionEn,];
}

