import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student.dart';

class FirestoreService {
  static final FirestoreService _instance = FirestoreService._internal();

  factory FirestoreService() {
    return _instance;
  }

  FirestoreService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'students';

  // Get all students
  Future<List<Student>> getStudents() async {
    try {
      final snapshot = await _firestore.collection(_collectionName).get();
      return snapshot.docs.map((doc) => Student.fromMap(doc.data(), doc.id)).toList();
    } catch (e) {
      throw Exception('Error getting students: $e');
    }
  }

  // Add student
  Future<String> addStudent(Student student) async {
    try {
      final docRef = await _firestore.collection(_collectionName).add(student.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Error adding student: $e');
    }
  }

  // Delete student
  Future<void> deleteStudent(String id) async {
    try {
      await _firestore.collection(_collectionName).doc(id).delete();
    } catch (e) {
      throw Exception('Error deleting student: $e');
    }
  }

  // Update student
  Future<void> updateStudent(String id, Student student) async {
    try {
      await _firestore.collection(_collectionName).doc(id).update(student.toMap());
    } catch (e) {
      throw Exception('Error updating student: $e');
    }
  }

  // Stream students
  Stream<List<Student>> getStudentsStream() {
    return _firestore.collection(_collectionName).snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Student.fromMap(doc.data(), doc.id))
          .toList(),
    );
  }
}
