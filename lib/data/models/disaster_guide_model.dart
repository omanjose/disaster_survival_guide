import 'dart:convert';
import 'package:equatable/equatable.dart';
import '../../core/constants/disaster_types.dart';

class DisasterGuideModel extends Equatable {
  final String id;
  final DisasterType type;
  final String title;
  final String description;
  final List<String> beforeSteps;
  final List<String> duringSteps;
  final List<String> afterSteps;
  final List<String> supplies;
  final String? icon;

  const DisasterGuideModel({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.beforeSteps,
    required this.duringSteps,
    required this.afterSteps,
    required this.supplies,
    this.icon,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString(),
      'title': title,
      'description': description,
      'beforeSteps': beforeSteps,
      'duringSteps': duringSteps,
      'afterSteps': afterSteps,
      'supplies': supplies,
      'icon': icon,
    };
  }

  factory DisasterGuideModel.fromJson(Map<String, dynamic> json) {
    return DisasterGuideModel(
      id: json['id'] as String,
      type: DisasterType.values.firstWhere(
            (e) => e.toString() == json['type'],
      ),
      title: json['title'] as String,
      description: json['description'] as String,
      beforeSteps: List<String>.from(json['beforeSteps'] as List),
      duringSteps: List<String>.from(json['duringSteps'] as List),
      afterSteps: List<String>.from(json['afterSteps'] as List),
      supplies: List<String>.from(json['supplies'] as List),
      icon: json['icon'] as String?,
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory DisasterGuideModel.fromJsonString(String jsonString) {
    return DisasterGuideModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
  }

  @override
  List<Object?> get props => [id, type, title, description, beforeSteps, duringSteps, afterSteps, supplies, icon];
}