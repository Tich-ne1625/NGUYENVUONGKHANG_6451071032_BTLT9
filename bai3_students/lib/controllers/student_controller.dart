import 'package:flutter/material.dart';
import '../models/student.dart';
import '../services/firestore_service.dart';

class StudentController extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<Student> _students = [];
  bool _isLoading = false;
  String? _error;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;
  String? get error => _error;

  StudentController() {
    loadStudents();
  }

  Future<void> loadStudents() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _students = await _firestoreService.getStudents();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addStudent({
    required String name,
    required int age,
    required String major,
  }) async {
    try {
      final student = Student(
        id: '',
        name: name,
        age: age,
        major: major,
      );
      await _firestoreService.addStudent(student);
      await loadStudents();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      await _firestoreService.deleteStudent(id);
      await loadStudents();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Stream<List<Student>> getStudentsStream() {
    return _firestoreService.getStudentsStream();
  }
}
