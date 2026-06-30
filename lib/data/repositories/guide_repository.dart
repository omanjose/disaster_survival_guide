import 'dart:convert';
import '../../core/constants/disaster_types.dart';
import '../../core/constants/storage_keys.dart';
import '../../core/utils/exceptions.dart';
import '../datasources/local_storage_service.dart';
import '../models/disaster_guide_model.dart';

class GuideRepository {
  final LocalStorageService _localStorage;

  GuideRepository(this._localStorage);

  Future<List<DisasterGuideModel>> getAllGuides() async {
    try {
      final guidesJson = _localStorage.getStringList(StorageKeys.guides);

      if (guidesJson == null || guidesJson.isEmpty) {
        // Initialize with default guides
        final defaultGuides = _getDefaultGuides();
        await _saveGuides(defaultGuides);
        return defaultGuides;
      }

      return guidesJson
          .map((json) => DisasterGuideModel.fromJsonString(json))
          .toList();
    } catch (e) {
      throw CacheException('Failed to load guides: $e');
    }
  }

  Future<DisasterGuideModel?> getGuideById(String id) async {
    try {
      final guides = await getAllGuides();
      return guides.firstWhere((guide) => guide.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<DisasterGuideModel>> getGuidesByType(DisasterType type) async {
    try {
      final guides = await getAllGuides();
      return guides.where((guide) => guide.type == type).toList();
    } catch (e) {
      throw CacheException('Failed to filter guides: $e');
    }
  }

  Future<void> _saveGuides(List<DisasterGuideModel> guides) async {
    try {
      final guidesJson = guides.map((guide) => guide.toJsonString()).toList();
      await _localStorage.setStringList(StorageKeys.guides, guidesJson);
    } catch (e) {
      throw CacheException('Failed to save guides: $e');
    }
  }

  List<DisasterGuideModel> _getDefaultGuides() {
    return [
      DisasterGuideModel(
        id: 'earthquake-001',
        type: DisasterType.earthquake,
        title: 'Earthquake Survival Guide',
        description: 'Learn how to stay safe during and after an earthquake',
        beforeSteps: [
          'Secure heavy furniture and appliances to walls',
          'Identify safe spots in each room (under sturdy tables, against interior walls)',
          'Prepare an emergency kit with supplies for 3 days',
          'Learn how to turn off gas, water, and electricity',
          'Develop a family communication plan',
        ],
        duringSteps: [
          'DROP to the ground',
          'COVER your head and neck under a sturdy table',
          'HOLD ON until shaking stops',
          'Stay away from windows and outside walls',
          'If outside, move away from buildings and power lines',
        ],
        afterSteps: [
          'Check yourself and others for injuries',
          'Inspect your home for damage',
          'Be prepared for aftershocks',
          'Listen to emergency broadcasts',
          'Stay out of damaged buildings',
        ],
        supplies: [
          'Water (1 gallon per person per day)',
          'Non-perishable food',
          'First aid kit',
          'Flashlight and extra batteries',
          'Whistle for signaling',
          'Dust mask',
          'Wrench to turn off utilities',
        ],
      ),
      DisasterGuideModel(
        id: 'flood-001',
        type: DisasterType.flood,
        title: 'Flood Preparedness',
        description: 'Essential steps to prepare for and survive a flood',
        beforeSteps: [
          'Know your flood risk and evacuation routes',
          'Purchase flood insurance',
          'Store important documents in waterproof containers',
          'Install check valves in plumbing',
          'Consider building barriers (levees, berms, floodwalls)',
        ],
        duringSteps: [
          'Evacuate immediately if told to do so',
          'Move to higher ground',
          'Avoid walking or driving through flood waters',
          'If trapped, go to highest level - not attic',
          'Signal for help from roof or window',
        ],
        afterSteps: [
          'Return home only when authorities say it\'s safe',
          'Avoid floodwater - it may be contaminated',
          'Document property damage with photos',
          'Clean and disinfect everything that got wet',
          'Watch for animals, especially snakes',
        ],
        supplies: [
          'Waterproof boots and gloves',
          'Bottled water',
          'Water purification tablets',
          'Emergency radio',
          'Life jackets',
          'Rope',
          'Sandbags',
        ],
      ),
      DisasterGuideModel(
        id: 'fire-001',
        type: DisasterType.fire,
        title: 'Fire Safety Guide',
        description: 'How to prevent, survive, and respond to fires',
        beforeSteps: [
          'Install smoke alarms on every level',
          'Test smoke alarms monthly',
          'Create and practice a fire escape plan',
          'Keep fire extinguishers accessible',
          'Clear exits and stairways',
        ],
        duringSteps: [
          'Alert others and activate fire alarm',
          'Evacuate immediately using stairs, not elevator',
          'Feel doors before opening - don\'t open if hot',
          'Crawl low under smoke',
          'Stop, drop, and roll if clothes catch fire',
        ],
        afterSteps: [
          'Call 911 from a safe location',
          'Do not re-enter burning building',
          'Seek medical attention for burns',
          'Document damage for insurance',
          'Contact Red Cross for assistance',
        ],
        supplies: [
          'Fire extinguishers (ABC type)',
          'Smoke detectors',
          'Carbon monoxide detectors',
          'Fire escape ladder (multi-story homes)',
          'Fireproof safe for documents',
          'Emergency contact list',
        ],
      ),
      DisasterGuideModel(
        id: 'hurricane-001',
        type: DisasterType.hurricane,
        title: 'Hurricane Preparedness',
        description: 'Complete guide to hurricane safety and survival',
        beforeSteps: [
          'Know your evacuation zone and routes',
          'Stock emergency supplies for 2 weeks',
          'Install storm shutters or board up windows',
          'Trim trees and secure outdoor items',
          'Fill bathtubs and containers with water',
        ],
        duringSteps: [
          'Stay indoors away from windows',
          'Go to interior room on lowest floor',
          'Lie on floor under sturdy furniture if needed',
          'Do not go outside during the eye of the storm',
          'Listen to weather updates continuously',
        ],
        afterSteps: [
          'Wait for all-clear from authorities',
          'Avoid floodwaters and downed power lines',
          'Use generators outside only',
          'Document damage with photos',
          'Boil or purify water before drinking',
        ],
        supplies: [
          'Plywood for windows',
          'Generator and fuel',
          'Battery-powered radio',
          'Prescription medications',
          'Cash and important documents',
          'Pet supplies',
          'Manual can opener',
        ],
      ),
    ];
  }
}