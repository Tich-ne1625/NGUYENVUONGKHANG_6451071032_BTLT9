class Student {
  final String id;
  final String name;
  final int age;
  final String major;

  Student({
    required this.id,
    required this.name,
    required this.age,
    required this.major,
  });

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'major': major,
    };
  }

  // Create from Firestore document
  factory Student.fromMap(Map<String, dynamic> map, String id) {
    return Student(
      id: id,
      name: map['name'] as String? ?? '',
      age: map['age'] as int? ?? 0,
      major: map['major'] as String? ?? '',
    );
  }
}
