import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final int age;
  final String city; // ex: "Lomé", "Kara", etc.
  final List<String> photoUrls;
  final String bio;

  // Préférences de recherche
  final int minPreferredAge;
  final int maxPreferredAge;
  final double maxDistanceKm;
  final String? preferredGender; // "male", "female", "all" ou null

  // Localisation
  final double latitude;
  final double longitude;
  final GeoPoint? geoPoint; // Pour requêtes géo Firestore si besoin

  // Métadonnées (optionnel)
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isOnline;

  const UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.photoUrls,
    required this.bio,
    required this.minPreferredAge,
    required this.maxPreferredAge,
    required this.maxDistanceKm,
    required this.latitude,
    required this.longitude,
    this.geoPoint,
    this.preferredGender,
    required this.createdAt,
    required this.updatedAt,
    required this.isOnline,
  });

  factory UserModel.empty(String id) {
    return UserModel(
      id: id,
      name: '',
      age: 18,
      city: '',
      photoUrls: const [],
      bio: '',
      minPreferredAge: 18,
      maxPreferredAge: 35,
      maxDistanceKm: 50,
      latitude: 0.0,
      longitude: 0.0,
      geoPoint: const GeoPoint(0.0, 0.0),
      preferredGender: null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isOnline: false,
    );
  }

  factory UserModel.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    final Timestamp? createdTs = data['createdAt'] as Timestamp?;
    final Timestamp? updatedTs = data['updatedAt'] as Timestamp?;

    final GeoPoint? gp = data['location'] as GeoPoint?;

    return UserModel(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      age: (data['age'] ?? 18) as int,
      city: (data['city'] ?? '') as String,
      photoUrls: List<String>.from(data['photoUrls'] ?? const []),
      bio: (data['bio'] ?? '') as String,
      minPreferredAge: (data['minPreferredAge'] ?? 18) as int,
      maxPreferredAge: (data['maxPreferredAge'] ?? 35) as int,
      maxDistanceKm: (data['maxDistanceKm'] ?? 50).toDouble(),
      latitude: (data['latitude'] ?? 0.0).toDouble(),
      longitude: (data['longitude'] ?? 0.0).toDouble(),
      geoPoint: gp,
      preferredGender: data['preferredGender'] as String?,
      createdAt: createdTs?.toDate() ?? DateTime.now(),
      updatedAt: updatedTs?.toDate() ?? DateTime.now(),
      isOnline: (data['isOnline'] ?? false) as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'city': city,
      'photoUrls': photoUrls,
      'bio': bio,
      'minPreferredAge': minPreferredAge,
      'maxPreferredAge': maxPreferredAge,
      'maxDistanceKm': maxDistanceKm,
      'latitude': latitude,
      'longitude': longitude,
      'location': geoPoint ?? GeoPoint(latitude, longitude),
      'preferredGender': preferredGender,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'isOnline': isOnline,
    };
  }

  UserModel copyWith({
    String? name,
    int? age,
    String? city,
    List<String>? photoUrls,
    String? bio,
    int? minPreferredAge,
    int? maxPreferredAge,
    double? maxDistanceKm,
    double? latitude,
    double? longitude,
    GeoPoint? geoPoint,
    String? preferredGender,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isOnline,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      city: city ?? this.city,
      photoUrls: photoUrls ?? this.photoUrls,
      bio: bio ?? this.bio,
      minPreferredAge: minPreferredAge ?? this.minPreferredAge,
      maxPreferredAge: maxPreferredAge ?? this.maxPreferredAge,
      maxDistanceKm: maxDistanceKm ?? this.maxDistanceKm,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      geoPoint: geoPoint ?? this.geoPoint,
      preferredGender: preferredGender ?? this.preferredGender,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}

