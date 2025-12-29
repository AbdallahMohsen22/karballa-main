import 'package:equatable/equatable.dart';

class ReviewsEntity extends Equatable {
  final bool? success;
  final String? message;
  final num? id;
  final num? rating;
  final String? review;
  final num? userId;
  final num? reviewableId;
  final String? reviewableType;
  final String? type;
  final UserEntity? user;
  final DateTime? updatedAt;

  const ReviewsEntity({
    this.success,
    this.message,
    this.id,
    this.rating,
    this.review,
    this.userId,
    this.reviewableId,
    this.reviewableType,
    this.type,
    this.user,
    this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [success, message, id, rating, review, userId, reviewableId, reviewableType, user, updatedAt,];

}

class UserEntity extends Equatable {
  final num? id;
  final String? firstName;
  final String? lastName;
  final String? avatar;

  const UserEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.avatar,
  });

  @override
  List<Object?> get props => [id, firstName, lastName, avatar,];
}