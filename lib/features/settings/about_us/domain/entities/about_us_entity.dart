import 'package:equatable/equatable.dart';

class AboutUsEntity extends Equatable {
  final bool? success;
  final String? message;
  final DataEntity? data;

  const AboutUsEntity({
    this.success,
    this.message,
    this.data,
  });

  @override
  List<Object?> get props => [success, message, data,];
}

class DataEntity extends Equatable {
  final num? id;
  final String? descriptionAr;
  final String? descriptionEn;

  const DataEntity({
    this.id,
    this.descriptionAr,
    this.descriptionEn,
  });

  @override
  List<Object?> get props => [id, descriptionAr, descriptionEn,];
}