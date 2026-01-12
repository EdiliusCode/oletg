import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../user_profile/data/models/user_model.dart';

// Provider qui contient la liste de profils à swiper.
// Ici Provider simple (données mock). On pourra passer à StateProvider/AsyncNotifier ensuite.
final discoveryUsersProvider = Provider<List<UserModel>>((ref) => _mockUsers);

final List<UserModel> _mockUsers = [
  UserModel(
    id: '1',
    name: 'Amina',
    age: 24,
    city: 'Lomé',
    photoUrls: const [
      'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg',
    ],
    bio: 'J\'aime la musique, les sorties tranquilles et découvrir de nouveaux restos à Lomé.',
    minPreferredAge: 22,
    maxPreferredAge: 32,
    maxDistanceKm: 30,
    latitude: 6.1375,
    longitude: 1.2123,
    geoPoint: null,
    preferredGender: 'male',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    isOnline: true,
  ),
  UserModel(
    id: '2',
    name: 'Koffi',
    age: 27,
    city: 'Kara',
    photoUrls: const [
      'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg',
    ],
    bio: 'Entrepreneur, fan de foot et de voyages. Basé à Kara.',
    minPreferredAge: 20,
    maxPreferredAge: 30,
    maxDistanceKm: 50,
    latitude: 9.5517,
    longitude: 1.1861,
    geoPoint: null,
    preferredGender: 'female',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    isOnline: false,
  ),
  UserModel(
    id: '3',
    name: 'Sandra',
    age: 22,
    city: 'Lomé',
    photoUrls: const [
      'https://images.pexels.com/photos/1130626/pexels-photo-1130626.jpeg',
    ],
    bio: 'Étudiante en marketing. J\'adore les séries et la plage.',
    minPreferredAge: 22,
    maxPreferredAge: 35,
    maxDistanceKm: 20,
    latitude: 6.15,
    longitude: 1.21,
    geoPoint: null,
    preferredGender: 'male',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    isOnline: true,
  ),
];

