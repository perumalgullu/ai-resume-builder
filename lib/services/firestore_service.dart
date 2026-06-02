import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> saveResume({
    required String name,
    required String email,
    required String phone,
    required String address,
    required String objective,
    required String education,
    required String skills,
    required String experience,
    required String projects,
    required String certifications,
    required String languages,
    required String github,
    required String linkedin,
  }) async {

    final user = FirebaseAuth.instance.currentUser;

    await _firestore.collection('resumes').add({

      'userId': user?.uid,

      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
      'objective': objective,
      'education': education,
      'skills': skills,
      'experience': experience,
      'projects': projects,
      'certifications': certifications,
      'languages': languages,
      'github': github,
      'linkedin': linkedin,

      'createdAt': Timestamp.now(),
    });
  }
}

