import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../core/firebase/flavor_firestore.dart';
import '../models/app_user_model.dart';

abstract interface class AuthRemoteDataSource {
  Stream<AppUserModel?> watchAuthState();

  AppUserModel? get currentUser;

  Future<AppUserModel> login({required String email, required String password});

  Future<AppUserModel> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetEmail(String email);

  Future<void> logout();
}

/// Auth accounts are shared by all flavors, while profiles live in each
/// flavor's own Firestore data.
class FirebaseAuthRemoteDataSource implements AuthRemoteDataSource {
  FirebaseAuthRemoteDataSource(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FlavorFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _profile(String userId) =>
      _firestore.collection(FirestoreCollections.users).doc(userId);

  @override
  Stream<AppUserModel?> watchAuthState() {
    // userChanges also fires when the display name is set after registration.
    return _auth.userChanges().map(
          (user) => user == null ? null : AppUserModel.fromFirebaseUser(user),
        );
  }

  @override
  AppUserModel? get currentUser {
    final user = _auth.currentUser;
    return user == null ? null : AppUserModel.fromFirebaseUser(user);
  }

  @override
  Future<AppUserModel> login({required String email, required String password}) async {
    final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final model = AppUserModel.fromFirebaseUser(credential.user!);
    // The account may have been created in another flavor, so make sure this
    // flavor has a profile too.
    await _profile(model.id).set({
      ...model.toMap(),
      'lastLoginAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    return model;
  }

  @override
  Future<AppUserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = credential.user!;
    await user.updateDisplayName(name);

    final model = AppUserModel(id: user.uid, name: name, email: email);
    await _profile(user.uid).set({
      ...model.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'lastLoginAt': FieldValue.serverTimestamp(),
    });
    return model;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> logout() => _auth.signOut();
}
