import 'package:dartz/dartz.dart';

import '../../../../../core/core.dart';
import '../entities/about_us_entity.dart';

abstract class AboutUsRepo {
  Future<Either<Failure, AboutUsEntity>> getAboutUsData();
}