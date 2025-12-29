import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/contact_us_entity.dart';
import '../repositories/contact_us_repo.dart';

class GetContactDataUseCase {
  final ContactUsRepo _contactUsRepo;

  GetContactDataUseCase({required ContactUsRepo contactUsRepo}) : _contactUsRepo = contactUsRepo;

  Future<Either<Failure, ContactUsEntity>> getContactData() async => await _contactUsRepo.getContactData();


}