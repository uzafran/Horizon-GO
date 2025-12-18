import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final CollectionReference users =
  FirebaseFirestore.instance.collection('users');

  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
  }) async {
    await users.add({
      'name': name,
      'email': email,
      'password': password,
      'role': role,
      'createdAt': Timestamp.now(),
    });
  }

  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    final snapshot = await users
        .where('email', isEqualTo: email)
        .where('password', isEqualTo: password)
        .get();

    return snapshot.docs.isNotEmpty;
  }
}
