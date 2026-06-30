import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/contact_repository.dart';
import 'contact_state.dart';
import 'contact_event.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  final ContactRepository contactRepository;

  ContactBloc({required this.contactRepository}) : super(ContactInitial()) {
    on<LoadContactsEvent>(_onLoadContacts);
    on<AddContactEvent>(_onAddContact);
    on<DeleteContactEvent>(_onDeleteContact);
  }

  Future<void> _onLoadContacts(LoadContactsEvent event, Emitter<ContactState> emit) async {
    try {
      emit(ContactLoading());
      final contacts = await contactRepository.getAllContacts();
      emit(ContactLoaded(contacts));
    } catch (e) {
      emit(ContactError('Failed to load contacts: $e'));
    }
  }

  Future<void> _onAddContact(AddContactEvent event, Emitter<ContactState> emit) async {
    try {
      await contactRepository.addContact(event.contact);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError('Failed to add contact: $e'));
    }
  }

  Future<void> _onDeleteContact(DeleteContactEvent event, Emitter<ContactState> emit) async {
    try {
      await contactRepository.deleteContact(event.id);
      add(LoadContactsEvent());
    } catch (e) {
      emit(ContactError('Failed to delete contact: $e'));
    }
  }
}
