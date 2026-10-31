import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/firestore_collections.dart';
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

class FirebaseAuthRemoteDataSource implements AuthRemoteDataSource {
  FirebaseAuthRemoteDataSource(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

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
    return AppUserModel.fromFirebaseUser(credential.user!);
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
    await _firestore.collection(FirestoreCollections.users).doc(user.uid).set({
      ...model.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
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
