import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/contact_us_entity.dart';

abstract class ContactUsRepo {
  Future<Either<Failure, ContactUsEntity>> getContactData();
}