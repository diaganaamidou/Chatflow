import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<bool> phoneExists(String phoneNumber) async {
    final snapshot = await _firestore
        .collection('users')
        .where('phoneNumber', isEqualTo: phoneNumber)
        .limit(1)
        .get();

    return snapshot.docs.isNotEmpty;
  }

  Future<void> createUserProfile({
    required String uid,
    required String firstName,
    required String lastName,
    required String country,
    required String countryCode,
    required String phoneNumber,
    required String email,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'firstName': firstName,
      'lastName': lastName,
      'country': country,
      'countryCode': countryCode,
      'phoneNumber': phoneNumber,
      'email': email,
      'username': '',
      'photoUrl': '',
      'bio': '',
      'isOnline': false,
      'lastSeen': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}