import 'package:equatable/equatable.dart';

import '../../../../../core/core.dart';

class EngineeringOfficesEntity extends Equatable {
  final num? page;
  final bool? success;
  final String? message;
  final EngineeringOfficesDataEntity? data;

  const EngineeringOfficesEntity({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [page, success, message, data,];
}

class EngineeringOfficesDataEntity extends Equatable {
  final List<OfficeDetailsEntity>? officeList;

  const EngineeringOfficesDataEntity({
    this.officeList,
  });

  @override
  List<Object?> get props => [officeList];


}

class OfficeDetailsEntity extends Equatable {
  final num? id;
  final String? name;
  final String? phone;
  final String? whatsapp;
  final String? email;
  final DateTime? establishDate;
  final String? address;
  final String? logo;
  final String? description;
  final String? reviewsAvgRating;
  final List<ReviewsEntity>? reviews;

  const OfficeDetailsEntity({
    this.id,
    this.name,
    this.phone,
    this.whatsapp,
    this.email,
    this.establishDate,
    this.address,
    this.logo,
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
        description,
        reviewsAvgRating,
        reviews,
      ];

}
