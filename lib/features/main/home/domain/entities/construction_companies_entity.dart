import 'package:equatable/equatable.dart';

import '../../../../../core/core.dart';

class ConstructionCompaniesEntity extends Equatable {
  final num? page;
  final bool? success;
  final String? message;
  final CompanyDataEntity? data;

  const ConstructionCompaniesEntity({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [page, success, message, data,];
}

class CompanyDataEntity extends Equatable {
  final List<CompanyDetailsEntity>? companyList;

  const CompanyDataEntity({
    this.companyList,
  });

  @override
  List<Object?> get props => [companyList];
}

class CompanyDetailsEntity extends Equatable {
  final num? id;
  final String? name;
  final String? phone;
  final String? whatsapp;
  final String? email;
  final DateTime? establishDate;
  final String? address;
  final String? logo;
  final String? type;
  final String? description;
  final String? reviewsAvgRating;
  final List<ReviewsEntity>? reviews;

  const CompanyDetailsEntity({
    this.id,
    this.name,
    this.phone,
    this.whatsapp,
    this.email,
    this.establishDate,
    this.address,
    this.logo,
    this.type,
    this.description,
    this.reviewsAvgRating,
    this.reviews,
  });

  @override
  List<Object?> get props =>
      [
        id,
        name,
        phone,
        whatsapp,
        email,
        establishDate,
        address,
        logo,
        type,
        description,
        reviewsAvgRating,
        reviews,
      ];
}
