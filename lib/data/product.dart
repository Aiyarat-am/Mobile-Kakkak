import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final String origin;
  final String lifeSpan;
  final String temperament;
  final String referenceImageId;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.origin,
    required this.lifeSpan,
    required this.temperament,
    required this.referenceImageId,
  });

  factory Product.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw StateError('Missing data for productId: ${doc.id}');
    }

    final rawId = data['id'];
    final resolvedId = rawId == null ? doc.id : rawId.toString();

    // Handle price as either num or String
    double parsePrice(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return Product(
      id: resolvedId,
      title: (data['title'] ?? '') as String,
      price: parsePrice(data['price']),
      description: (data['description'] ?? '') as String,
      category: (data['category'] ?? '') as String,
      image: (data['image'] ?? '') as String,
      origin: (data['origin'] ?? '') as String,
      lifeSpan: (data['lifeSpan'] ?? '') as String,
      temperament: (data['temperament'] ?? '') as String,
      referenceImageId: (data['referenceImageId'] ?? '') as String,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    // Handle price as either num or String
    double parsePrice(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return Product(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '') as String,
      price: parsePrice(json['price']),
      description: (json['description'] ?? '') as String,
      category: (json['category'] ?? '') as String,
      image: (json['image'] ?? '') as String,
      origin: (json['origin'] ?? '') as String,
      lifeSpan: (json['lifeSpan'] ?? '') as String,
      temperament: (json['temperament'] ?? '') as String,
      referenceImageId: (json['referenceImageId'] ?? '') as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'description': description,
        'category': category,
        'image': image,
        'origin': origin,
        'lifeSpan': lifeSpan,
        'temperament': temperament,
        'referenceImageId': referenceImageId,
      };

  Map<String, dynamic> toFirestore() => toJson()..remove('id');
}