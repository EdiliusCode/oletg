import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';
import '../../../../injection/providers.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(
    firestore: ref.read(firebaseFirestoreProvider),
    storage: ref.read(firebaseStorageProvider),
  );
});

/// Provider qui vérifie si le profil utilisateur existe
final userProfileExistsProvider = FutureProvider<bool>((ref) async {
  final auth = ref.watch(firebaseAuthProvider);
  final user = auth.currentUser;
  if (user == null) return false;

  final repository = ref.read(userRepositoryProvider);
  return await repository.profileExists(user.uid);
});

/// Provider qui charge le profil utilisateur actuel
final currentUserProfileProvider = FutureProvider<UserModel?>((ref) async {
  final auth = ref.watch(firebaseAuthProvider);
  final user = auth.currentUser;
  if (user == null) return null;

  final repository = ref.read(userRepositoryProvider);
  return await repository.getUserProfile(user.uid);
});
