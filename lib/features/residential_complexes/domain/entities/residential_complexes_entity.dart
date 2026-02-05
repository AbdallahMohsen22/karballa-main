import 'package:equatable/equatable.dart';
import '../../../../core/shared/entities/unit_entity.dart';

class ResidentialComplexesEntity extends Equatable {
  final num? page;
  final bool? success;
  final String? message;
  final ResidentialComplexesDataEntity? data;

  const ResidentialComplexesEntity({
    this.page,
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [
        page,
        success,
        message,
        data,
      ];
}

class ResidentialComplexesDataEntity extends Equatable {
  final List<ResidentialComplexesDetailsEntity>? officesList;

  const ResidentialComplexesDataEntity({
    this.officesList,
  });

  @override
  List<Object?> get props => [officesList];
}

class ResidentialComplexesDetailsEntity extends Equatable {
  final num? id;
  final String? nameAr;
  final String? nameEn;
  final String? userName;
  final String? shortDescriptionAr;
  final String? shortDescriptionEn;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? whatsappNumber;
  final String? image;
  final String? publisherName;
  final String? publisherAvatar;
  final String? createdAt;
  final List<BuildingImagesEntity>? buildingImages;
  final List<PostEntity>? posts;

  final String? videoUrl;
  final LocationEntity? location;

  const ResidentialComplexesDetailsEntity({
    this.id,
    this.nameAr,
    this.nameEn,
    this.userName,
    this.shortDescriptionAr,
    this.shortDescriptionEn,
    this.descriptionAr,
    this.descriptionEn,
    this.whatsappNumber,
    this.image,
    this.publisherName,
    this.publisherAvatar,
    this.createdAt,
    this.buildingImages,
    this.posts,
    this.videoUrl,
    this.location,
  });

  @override
  List<Object?> get props => [
        id,
        nameAr,
        nameEn,
        userName,
        shortDescriptionAr,
        shortDescriptionEn,
        descriptionAr,
        descriptionEn,
        whatsappNumber,
        image,
        publisherName,
        publisherAvatar,
        createdAt,
        buildingImages,
        posts,
        videoUrl,
        location,
      ];
}

class PostEntity extends Equatable {
  final num? id;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? image;
  final int? residentialComplexId;
  final int? shareNumber;
  final String? createdAt;

  const PostEntity(
      {this.id,
      this.descriptionAr,
      this.descriptionEn,
      this.image,
      this.residentialComplexId,
      this.shareNumber,
      this.createdAt});

  @override
  List<Object?> get props => [
        id,
        descriptionAr,
        descriptionEn,
        image,
        residentialComplexId,
        createdAt,
      ];
}

class BuildingImagesEntity extends Equatable {
  final num? id;
  final String? image;
  final int? residentialComplexId;
  final String? createdAt;

  const BuildingImagesEntity(
      {this.id, this.image, this.residentialComplexId, this.createdAt});

  @override
  List<Object?> get props => [
        id,
        image,
        residentialComplexId,
        createdAt,
      ];
}
