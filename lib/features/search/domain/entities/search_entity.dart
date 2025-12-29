import 'package:equatable/equatable.dart';

class SearchEntity extends Equatable {
  final String? categoryName;
  final bool? success;
  final String? message;
  final SearchDataEntity? data;

  const SearchEntity({
    this.categoryName,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [categoryName, success, message, data,];

}

class SearchDataEntity extends Equatable {
  final List<SearchPropertyDetailsEntity>? myAdsList;

  const SearchDataEntity({
    this.myAdsList,
  });

  @override
  List<Object?> get props => [myAdsList,];

}

class SearchPropertyDetailsEntity extends Equatable {
  final num? id;
  final String? name;
  final String? type;
  final String? price;
  final num? area;
  final num? regionId;
  final SearchPropertyLocationEntity? location;
  final String? phone;
  final num? status;
  final num? ownerId;
  final num? categoryId;
  final String? description;
  final bool? isFavorite;

  const SearchPropertyDetailsEntity({
    this.id,
    this.name,
    this.type,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.status,
    this.ownerId,
    this.categoryId,
    this.description,
    this.isFavorite,
  });

  @override
  List<Object?> get props =>
      [
        id,
        name,
        type,
        price,
        area,
        regionId,
        location,
        phone,
        status,
        ownerId,
        categoryId,
        description,
        isFavorite,
      ];

}

class SearchPropertyLocationEntity extends Equatable {
  final String? lat;
  final String? long;

  const SearchPropertyLocationEntity({
    this.lat,
    this.long,
  });

  @override
  List<Object?> get props => [lat, long];

}
