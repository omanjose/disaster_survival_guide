import 'dart:convert';
import 'package:equatable/equatable.dart';

class ChecklistItemModel extends Equatable {
  final String id;
  final String title;
  final bool isCompleted;
  final String? description;

  const ChecklistItemModel({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'description': description,
    };
  }

  factory ChecklistItemModel.fromJson(Map<String, dynamic> json) {
    return ChecklistItemModel(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      description: json['description'] as String?,
    );
  }

  ChecklistItemModel copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    String? description,
  }) {
    return ChecklistItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => [id, title, isCompleted, description];
}

class ChecklistModel extends Equatable {
  final String id;
  final String title;
  final String category;
  final List<ChecklistItemModel> items;
  final DateTime createdAt;

  const ChecklistModel({
    required this.id,
    required this.title,
    required this.category,
    required this.items,
    required this.createdAt,
  });

  double get completionPercentage {
    if (items.isEmpty) return 0;
    final completed = items.where((item) => item.isCompleted).length;
    return (completed / items.length) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'items': items.map((item) => item.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ChecklistModel.fromJson(Map<String, dynamic> json) {
    return ChecklistModel(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      items: (json['items'] as List)
          .map((item) => ChecklistItemModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory ChecklistModel.fromJsonString(String jsonString) {
    return ChecklistModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
  }

  @override
  List<Object?> get props => [id, title, category, items, createdAt];
}