// lib/data/repositories/checklist_repository.dart
import 'package:uuid/uuid.dart';
import '../../core/constants/storage_keys.dart';
import '../../core/utils/exceptions.dart';
import '../datasources/local_storage_service.dart';
import '../models/check_list_model.dart';


class ChecklistRepository {
  final LocalStorageService _localStorage;
  final Uuid _uuid = const Uuid();

  ChecklistRepository(this._localStorage);

  Future<List<ChecklistModel>> getAllChecklists() async {
    try {
      final checklistsJson = _localStorage.getStringList(StorageKeys.checklists);

      if (checklistsJson == null || checklistsJson.isEmpty) {
        final defaultChecklists = _getDefaultChecklists();
        await _saveChecklists(defaultChecklists);
        return defaultChecklists;
      }

      return checklistsJson
          .map((json) => ChecklistModel.fromJsonString(json))
          .toList();
    } catch (e) {
      throw CacheException('Failed to load checklists: $e');
    }
  }

  Future<void> updateChecklist(ChecklistModel checklist) async {
    try {
      final checklists = await getAllChecklists();
      final index = checklists.indexWhere((c) => c.id == checklist.id);

      if (index != -1) {
        checklists[index] = checklist;
        await _saveChecklists(checklists);
      }
    } catch (e) {
      throw CacheException('Failed to update checklist: $e');
    }
  }

  Future<void> toggleItem(String checklistId, String itemId) async {
    try {
      final checklists = await getAllChecklists();
      final checklistIndex = checklists.indexWhere((c) => c.id == checklistId);

      if (checklistIndex != -1) {
        final checklist = checklists[checklistIndex];
        final itemIndex = checklist.items.indexWhere((i) => i.id == itemId);

        if (itemIndex != -1) {
          final updatedItems = List<ChecklistItemModel>.from(checklist.items);
          updatedItems[itemIndex] = updatedItems[itemIndex].copyWith(
            isCompleted: !updatedItems[itemIndex].isCompleted,
          );

          final updatedChecklist = ChecklistModel(
            id: checklist.id,
            title: checklist.title,
            category: checklist.category,
            items: updatedItems,
            createdAt: checklist.createdAt,
          );

          checklists[checklistIndex] = updatedChecklist;
          await _saveChecklists(checklists);
        }
      }
    } catch (e) {
      throw CacheException('Failed to toggle item: $e');
    }
  }

  Future<void> _saveChecklists(List<ChecklistModel> checklists) async {
    final checklistsJson = checklists.map((c) => c.toJsonString()).toList();
    await _localStorage.setStringList(StorageKeys.checklists, checklistsJson);
  }

  List<ChecklistModel> _getDefaultChecklists() {
    return [
      ChecklistModel(
        id: 'emergency-kit',
        title: 'Emergency Kit Essentials',
        category: 'Preparation',
        createdAt: DateTime.now(),
        items: [
          ChecklistItemModel(id: '1', title: 'Water (1 gallon per person per day for 3 days)'),
          ChecklistItemModel(id: '2', title: 'Non-perishable food (3-day supply)'),
          ChecklistItemModel(id: '3', title: 'Battery-powered or hand crank radio'),
          ChecklistItemModel(id: '4', title: 'Flashlight and extra batteries'),
          ChecklistItemModel(id: '5', title: 'First aid kit'),
          ChecklistItemModel(id: '6', title: 'Whistle to signal for help'),
          ChecklistItemModel(id: '7', title: 'Dust mask or cloth'),
          ChecklistItemModel(id: '8', title: 'Moist towelettes and garbage bags'),
          ChecklistItemModel(id: '9', title: 'Wrench or pliers to turn off utilities'),
          ChecklistItemModel(id: '10', title: 'Manual can opener'),
          ChecklistItemModel(id: '11', title: 'Cell phone with chargers and backup battery'),
        ],
      ),
      ChecklistModel(
        id: 'home-prep',
        title: 'Home Preparation',
        category: 'Prevention',
        createdAt: DateTime.now(),
        items: [
          ChecklistItemModel(id: '1', title: 'Install smoke alarms on every level'),
          ChecklistItemModel(id: '2', title: 'Test smoke alarms monthly'),
          ChecklistItemModel(id: '3', title: 'Secure heavy furniture to walls'),
          ChecklistItemModel(id: '4', title: 'Store important documents in waterproof container'),
          ChecklistItemModel(id: '5', title: 'Know how to shut off utilities'),
          ChecklistItemModel(id: '6', title: 'Create evacuation plan'),
          ChecklistItemModel(id: '7', title: 'Identify safe rooms for different disasters'),
          ChecklistItemModel(id: '8', title: 'Keep fire extinguisher accessible'),
        ],
      ),
    ];
  }
}