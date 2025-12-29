
import 'package:equatable/equatable.dart';

class SocialMediaLinksEntity extends Equatable {
  final bool? success;
  final String? message;
  final LinksEntity? links;

  const SocialMediaLinksEntity({
    this.success,
    this.message,
    this.links,
  });

  @override
  List<Object?> get props => [success, message, links,];

}

class LinksEntity extends Equatable{
  final num? id;
  final String? facebook;
  final String? twitter;
  final String? youtube;
  final String? instagram;
  final String? snapchat;
  final String? tiktok;
  final String? pinterest;

  const LinksEntity({
    this.id,
    this.facebook,
    this.twitter,
    this.youtube,
    this.instagram,
    this.snapchat,
    this.tiktok,
    this.pinterest,
  });

  @override
  List<Object?> get props =>
      [id, facebook, twitter, youtube, instagram, snapchat, tiktok, pinterest,];
}
