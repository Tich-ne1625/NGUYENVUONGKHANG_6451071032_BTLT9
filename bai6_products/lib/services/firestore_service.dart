import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class FirestoreService {
  static final FirestoreService _instance = FirestoreService._internal();

  factory FirestoreService() {
    return _instance;
  }

  FirestoreService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'products';

  // Get products with filters and sorting
  Future<List<Product>> getProducts({
    String? category,
    String sortBy = 'name', // 'price_asc', 'price_desc', 'name'
    int limit = 5,
  }) async {
    try {
      Query query = _firestore.collection(_collectionName);

      // Filter by category if provided
      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }

      // Sort by price
      if (sortBy == 'price_asc') {
        query = query.orderBy('price', descending: false);
      } else if (sortBy == 'price_desc') {
        query = query.orderBy('price', descending: true);
      } else {
        query = query.orderBy('name');
      }

      // Limit results
      query = query.limit(limit);

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => Product.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList();
    } catch (e) {
      throw Exception('Error getting products: $e');
    }
  }

  // Get all categories
  Future<List<String>> getCategories() async {
    try {
      final snapshot = await _firestore.collection(_collectionName).get();
      final categories = <String>{};
      for (final doc in snapshot.docs) {
        final category = doc['category'] as String?;
        if (category != null && category.isNotEmpty) {
          categories.add(category);
        }
      }
      return categories.toList()..sort();
    } catch (e) {
      throw Exception('Error getting categories: $e');
    }
  }

  // Add product (for testing)
  Future<String> addProduct(Product product) async {
    try {
      final docRef = await _firestore.collection(_collectionName).add(product.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Error adding product: $e');
    }
  }

  // Stream products with filters
  Stream<List<Product>> getProductsStream({
    String? category,
    String sortBy = 'name',
    int limit = 5,
  }) {
    try {
      Query query = _firestore.collection(_collectionName);

      if (category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }

      if (sortBy == 'price_asc') {
        query = query.orderBy('price', descending: false);
      } else if (sortBy == 'price_desc') {
        query = query.orderBy('price', descending: true);
      } else {
        query = query.orderBy('name');
      }

      query = query.limit(limit);

      return query.snapshots().map(
        (snapshot) => snapshot.docs
            .map((doc) => Product.fromMap(doc.data() as Map<String, dynamic>, doc.id))
            .toList(),
      );
    } catch (e) {
      throw Exception('Error getting products stream: $e');
    }
  }
}
