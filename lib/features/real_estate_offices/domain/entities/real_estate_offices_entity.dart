import 'package:equatable/equatable.dart';

class RealEstateOfficesEntity extends Equatable {
  final num? page;
  final bool? success;
  final String? message;
  final RealEstateOfficesDataEntity? data;

  const RealEstateOfficesEntity({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [page, success, message, data,];

}

class RealEstateOfficesDataEntity extends Equatable {
  final List<RealEstateOfficeDetailsEntity>? officesList;

  const RealEstateOfficesDataEntity({
    this.officesList,
  });

  @override
  List<Object?> get props => [officesList];

}

class RealEstateOfficeDetailsEntity extends Equatable {
  final num? id;
  final String? role;
  final String? firstName;
  final String? lastName;
  final String? officeName;
  final String? avatar;
  final String? phone;
  final String? address;
  final num? status;

  const RealEstateOfficeDetailsEntity({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.officeName,
    this.avatar,
    this.phone,
    this.address,
    this.status,
  });

  @override
  List<Object?> get props =>
      [
        id,
        role,
        firstName,
        lastName,
        officeName,
        avatar,
        phone,
        address,
        status,
      ];

}
