import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';

class AppUserModel extends AppUser {
  const AppUserModel({required super.id, required super.name, required super.email});

  factory AppUserModel.fromFirebaseUser(User user) {
    final email = user.email ?? '';
    final displayName = user.displayName;
    return AppUserModel(
      id: user.uid,
      email: email,
      name: (displayName == null || displayName.isEmpty) ? email.split('@').first : displayName,
    );
  }

  Map<String, dynamic> toMap() => {'name': name, 'email': email};
}
