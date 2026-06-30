import 'package:equatable/equatable.dart';
import '../../../data/models/emergency_contact_model.dart';

abstract class ContactEvent extends Equatable {
  const ContactEvent();
  @override
  List<Object?> get props => [];
}

class LoadContactsEvent extends ContactEvent {}

class AddContactEvent extends ContactEvent {
  final EmergencyContactModel contact;
  const AddContactEvent(this.contact);
  @override
  List<Object?> get props => [contact];
}

class DeleteContactEvent extends ContactEvent {
  final String id;
  const DeleteContactEvent(this.id);
  @override
  List<Object?> get props => [id];
}