import 'package:dartz/dartz.dart';

import 'package:karballa/features/settings/contact_us/domain/entities/contact_us_entity.dart';

import '../../../../../core/core.dart';
import '../../domain/repositories/contact_us_repo.dart';

class ContactUsRepoImpl implements ContactUsRepo {
  final ApiClient _contactUsService;

  ContactUsRepoImpl({required ApiClient contactUsService}) : _contactUsService = contactUsService;
  @override
  Future<Either<Failure, ContactUsEntity>> getContactData() async {
   return await executeAndHandleError(() => _contactUsService.getContactData(),);
  }

}