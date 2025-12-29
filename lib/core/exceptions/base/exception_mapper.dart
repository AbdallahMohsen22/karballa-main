// ignore_for_file: one_member_abstracts

import 'app_exception.dart';

abstract class ExceptionMapper<T extends AppException> {
  T map(Object? exception);
}
