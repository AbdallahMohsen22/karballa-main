import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:karballa/features/create_ad/domain/entities/ownership_types_entity.dart';

import '../../../../core/core.dart';
import '../../domain/entities/create_ad_entity.dart';
import '../../domain/repositories/create_ad_repo.dart';
import '../models/create_ad_model.dart';

class CreateAdRepoImpl implements CreateAdRepo {
  final ApiClient _createAdService;
  // final CreateAdService _createAdService;
  CreateAdRepoImpl({required ApiClient createAdService})
      : _createAdService = createAdService;

  @override
  Future<Either<Failure, OwnershipTypesEntity>> getOwnershipTypes() async {
    return await executeAndHandleError(
      () => _createAdService.getOwnershipTypes(),
    );
  }

  @override
  Future<Either<Failure, CreateAdEntity>> createAd(
    CreateAdModel createAdModel,
  ) async {
    final formData = FormData();

    // Add text fields
    _addTextFields(formData, createAdModel);

    // Add location if exists
    _addLocationFields(formData, createAdModel.location);

    // Add images if exists
    if (createAdModel.images != null && createAdModel.images!.isNotEmpty) {
      await _addImageFiles(formData, createAdModel.images!);
    }

    // Add video if exists
    if (createAdModel.videoUrl != null) {
      if (createAdModel.videoUrl!.toLowerCase().startsWith("http") ||
          createAdModel.videoUrl!.toLowerCase().startsWith("https")) {
        formData.fields.add(MapEntry('video_url', createAdModel.videoUrl!));
      } else {
        await _addVideoFile(formData, createAdModel.videoUrl!);
      }
    }

    return await executeAndHandleError(
      () => _createAdService.createAd(AppVars.bearerToken, formData),
    );
  }

  void _addTextFields(FormData formData, CreateAdModel model) {
    final fields = [
      _FieldEntry('name', model.name),
      _FieldEntry('product_type_id', model.productTypeId?.toString()),
      if (model.ownershipTypeId != null)
        _FieldEntry('ownership_type_id', model.ownershipTypeId?.toString()),
      _FieldEntry('price', model.price?.toString()),
      _FieldEntry('area', model.area?.isNotEmpty == true ? model.area : '200'),
      _FieldEntry('region_id', model.regionId?.toString() ?? "1"),
      _FieldEntry('phone', model.phone),
      _FieldEntry('owner_id', model.ownerId?.toString()),
      _FieldEntry('category_id', model.categoryId?.toString()),
      _FieldEntry('description', model.description),
    ];

    for (final field in fields) {
      if (field.value != null) {
        formData.fields.add(MapEntry(field.key, field.value!));
      }
    }
  }

  void _addLocationFields(FormData formData, Map<String, dynamic>? location) {
    if (location != null) {
      formData.fields.addAll([
        MapEntry('location[lat]', location['lat'].toString()),
        MapEntry('location[long]', location['long'].toString()),
      ]);
    }
  }

  Future<void> _addImageFiles(
      FormData formData, List<String> imagePaths) async {
    final files = await Future.wait(
      imagePaths.map((path) async {
        return await MultipartFile.fromFile(path,
            filename: path.split('/').last);
      }),
    );

    for (final file in files) {
      formData.files.add(MapEntry('images[]', file));
    }
  }

  Future<void> _addVideoFile(FormData formData, String videoPath) async {
    final file = await MultipartFile.fromFile(videoPath,
        filename: videoPath.split('/').last);
    formData.files.add(MapEntry('video_url', file));
  }
}

class _FieldEntry {
  final String key;
  final String? value;

  _FieldEntry(this.key, this.value);
}
