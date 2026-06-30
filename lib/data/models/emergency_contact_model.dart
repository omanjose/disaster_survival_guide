import 'dart:convert';
import 'package:equatable/equatable.dart';

class EmergencyContactModel extends Equatable {
  final String id;
  final String name;
  final String phoneNumber;
  final String? relationship;
  final String? email;
  final bool isPrimary;
  final DateTime createdAt;

  const EmergencyContactModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.relationship,
    this.email,
    this.isPrimary = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'relationship': relationship,
      'email': email,
      'isPrimary': isPrimary,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory EmergencyContactModel.fromJson(Map<String, dynamic> json) {
    return EmergencyContactModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      relationship: json['relationship'] as String?,
      email: json['email'] as String?,
      isPrimary: json['isPrimary'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory EmergencyContactModel.fromJsonString(String jsonString) {
    return EmergencyContactModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
  }

  EmergencyContactModel copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? relationship,
    String? email,
    bool? isPrimary,
    DateTime? createdAt,
  }) {
    return EmergencyContactModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      relationship: relationship ?? this.relationship,
      email: email ?? this.email,
      isPrimary: isPrimary ?? this.isPrimary,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, name, phoneNumber, relationship, email, isPrimary, createdAt];
}