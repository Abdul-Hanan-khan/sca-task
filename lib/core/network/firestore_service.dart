
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // Private constructor
  FirestoreService._internal();
  // Singleton instance
  static final FirestoreService _instance = FirestoreService._internal();
  factory FirestoreService() => _instance;
  static final FirebaseFirestore db = FirebaseFirestore.instance;
}
