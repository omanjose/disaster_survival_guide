import 'package:uuid/uuid.dart';
import '../../core/constants/storage_keys.dart';
import '../../core/utils/exceptions.dart';
import '../datasources/local_storage_service.dart';
import '../models/emergency_contact_model.dart';

class ContactRepository {
  final LocalStorageService _localStorage;
  final Uuid _uuid = const Uuid();

  ContactRepository(this._localStorage);

  Future<List<EmergencyContactModel>> getAllContacts() async {
    try {
      final contactsJson = _localStorage.getStringList(StorageKeys.contacts);

      if (contactsJson == null || contactsJson.isEmpty) {
        return [];
      }

      return contactsJson
          .map((json) => EmergencyContactModel.fromJsonString(json))
          .toList();
    } catch (e) {
      throw CacheException('Failed to load contacts: $e');
    }
  }

  Future<void> addContact(EmergencyContactModel contact) async {
    try {
      final contacts = await getAllContacts();
      contacts.add(contact);
      await _saveContacts(contacts);
    } catch (e) {
      throw CacheException('Failed to add contact: $e');
    }
  }

  Future<void> updateContact(EmergencyContactModel contact) async {
    try {
      final contacts = await getAllContacts();
      final index = contacts.indexWhere((c) => c.id == contact.id);

      if (index != -1) {
        contacts[index] = contact;
        await _saveContacts(contacts);
      }
    } catch (e) {
      throw CacheException('Failed to update contact: $e');
    }
  }

  Future<void> deleteContact(String id) async {
    try {
      final contacts = await getAllContacts();
      contacts.removeWhere((c) => c.id == id);
      await _saveContacts(contacts);
    } catch (e) {
      throw CacheException('Failed to delete contact: $e');
    }
  }

  Future<void> _saveContacts(List<EmergencyContactModel> contacts) async {
    final contactsJson = contacts.map((c) => c.toJsonString()).toList();
    await _localStorage.setStringList(StorageKeys.contacts, contactsJson);
  }
}