import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';

class ProductController extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<Product> _products = [];
  List<String> _categories = [];
  String? _selectedCategory;
  String _sortBy = 'name'; // 'name', 'price_asc', 'price_desc'
  bool _isLoading = false;
  String? _error;
  static const int _limit = 5;

  List<Product> get products => _products;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;
  String get sortBy => _sortBy;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProductController() {
    initialize();
  }

  Future<void> initialize() async {
    await loadCategories();
    await loadProducts();
  }

  Future<void> loadCategories() async {
    try {
      _categories = await _firestoreService.getCategories();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await _firestoreService.getProducts(
        category: _selectedCategory,
        sortBy: _sortBy,
        limit: _limit,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> setCategory(String? category) async {
    _selectedCategory = category;
    await loadProducts();
  }

  Future<void> setSortBy(String sortBy) async {
    _sortBy = sortBy;
    await loadProducts();
  }

  Stream<List<Product>> getProductsStream() {
    return _firestoreService.getProductsStream(
      category: _selectedCategory,
      sortBy: _sortBy,
      limit: _limit,
    );
  }
}
