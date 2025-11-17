// lib/domain/entities/note.dart

import 'package:equatable/equatable.dart';

/// Pure domain entity representing a Note.
/// Kept minimal and dependency-free so domain/usecases can rely on it.
class Note extends Equatable {
  final int? id; // nullable: new notes created locally may not have an id from backend
  final String title;
  final String description;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Note({
    this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, title, description, createdAt, updatedAt];

  /// Convert domain entity to a simple map for storage/network.
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// Create domain entity from a map (e.g., from JSON).
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] is int ? map['id'] as int : int.tryParse('${map['id']}'),
      title: map['title'] ?? '',
      description: map['body'] ?? map['description'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
      updatedAt:
          map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
    );
  }

  /// Helper to copy the note with changes (immutable pattern).
  Note copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
