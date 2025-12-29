import 'package:equatable/equatable.dart';

class ContactUsEntity extends Equatable {
  final bool? success;
  final String? message;
  final ContactDataEntity? contactData;

  const ContactUsEntity({
    this.success,
    this.message,
    this.contactData,
  });

  @override
  List<Object?> get props => [success, message, contactData,];

}

class ContactDataEntity extends Equatable {
  final num? id;
  final String? phone;
  final String? email;
  final String? address;
  final String? whatsappNumber;

  const ContactDataEntity({
    this.id,
    this.phone,
    this.email,
    this.address,
    this.whatsappNumber,
  });

  @override
  List<Object?> get props => [id, phone, email, address, whatsappNumber,];

}
