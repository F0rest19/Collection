import 'package:cloud_firestore/cloud_firestore.dart';

class CardModel {
  final String id;
  final String name;
  final String rarity;
  final String category;
  final String condition;
  final DateTime acquisitionDate;
  final String notes;
  final List<String> tags;
  final String? imageUrl;
  final String? collectionId;
  final String ownerId;
  final DateTime createdAt;
  final DateTime? updatedAt;

  CardModel({
    required this.id,
    required this.name,
    required this.rarity,
    required this.category,
    required this.condition,
    required this.acquisitionDate,
    required this.notes,
    required this.tags,
    this.imageUrl,
    this.collectionId,
    required this.ownerId,
    required this.createdAt,
    this.updatedAt,
  });

  // Convert Firestore map to CardModel
  factory CardModel.fromMap(String docId, Map<String, dynamic> data) {
    return CardModel(
      id: docId,
      name: data['name'],
      rarity: data['rarity'],
      category: data['category'],
      condition: data['condition'],
      acquisitionDate: (data['acquisitionDate'] as Timestamp).toDate(),
      notes: data['notes'] ?? "",
      tags: List<String>.from(data['tags'] ?? []),
      imageUrl: data['imageUrl'],
      collectionId: data['collectionId'],
      ownerId: data['ownerId'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null ? (data['updatedAt'] as Timestamp).toDate() : null,
    );
  }

  // Convert CardModel to map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'rarity': rarity,
      'category': category,
      'condition': condition,
      'acquisitionDate': acquisitionDate,
      'notes': notes,
      'tags': tags,
      'imageUrl': imageUrl,
      'collectionId': collectionId,
      'ownerId': ownerId,
      'createdAt': createdAt,
      'updatedAt': DateTime.now(),
    };
  }
}