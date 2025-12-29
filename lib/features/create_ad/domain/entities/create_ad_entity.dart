import 'package:equatable/equatable.dart';

class CreateAdEntity extends Equatable {
  final bool? success;
  final String? message;
  final String? name;
  final num? productTypeId;
  final num? ownershipTypeId;
  final num? price;
  final String? area;
  final num? regionId;
  final Map<String, num>? location;
  final String? phone;
  final num? ownerId;
  final num? categoryId;
  final String? description;
  final List<String>? images;
  final String? videoUrl;


  const CreateAdEntity({
    this.success,
    this.message,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.ownerId,
    this.categoryId,
    this.description,
    this.images,
    this.videoUrl,
  });

  @override
  List<Object?> get props =>
      [
        success,
        message,
        name,
        productTypeId,
        ownershipTypeId,
        price,
        area,
        regionId,
        location,
        phone,
        ownerId,
        categoryId,
        description,
        images,
        videoUrl,
      ];
}