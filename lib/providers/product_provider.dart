import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

/// Product Provider - Manages product data state
/// 
/// NOTE: Network request implementation - This provider fetches product data
/// from the product service which would typically make API calls.
class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();
  List<ProductModel> _products = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedCategory;
  String _searchQuery = '';

  List<ProductModel> get products => _products;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  /// Get popular products
  List<ProductModel> get popularProducts {
    return _products.where((p) => p.isPopular).toList();
  }

  /// Get products filtered by selected category and search query
  List<ProductModel> get filteredProducts {
    var results = _products;
    if (_selectedCategory != null) {
      results = results.where((p) => p.category == _selectedCategory).toList();
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      
      // Filter items that match in any field
      results = results.where((p) =>
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.description.toLowerCase().contains(q),
      ).toList();

      // Sort by relevance: Name > Description > Category
      results.sort((a, b) {
        final aName = a.name.toLowerCase().contains(q);
        final bName = b.name.toLowerCase().contains(q);
        if (aName && !bName) return -1;
        if (!aName && bName) return 1;

        final aDesc = a.description.toLowerCase().contains(q);
        final bDesc = b.description.toLowerCase().contains(q);
        if (aDesc && !bDesc) return -1;
        if (!aDesc && bDesc) return 1;

        final aCat = a.category.toLowerCase().contains(q);
        final bCat = b.category.toLowerCase().contains(q);
        if (aCat && !bCat) return -1;
        if (!aCat && bCat) return 1;

        return 0;
      });
    }
    return results;
  }

  /// Update search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Clear search query
  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  /// Initialize - load products and categories
  /// 
  /// NOTE: Network request - This triggers API calls to fetch product data
  Future<void> init() async {
    await loadProducts();
    await loadCategories();
  }

  /// Load all products
  /// 
  /// NOTE: Network request - This calls the product service which would typically
  /// make a GET request to /products endpoint
  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _productService.getProducts();
    } catch (e) {
      _errorMessage = 'Failed to load products: ${e.toString()}';
      print('[ProductProvider] Load products error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Load categories
  /// 
  /// NOTE: Network request - This calls the product service which would typically
  /// make a GET request to /categories endpoint
  Future<void> loadCategories() async {
    try {
      _categories = await _productService.getCategories();
    } catch (e) {
      print('[ProductProvider] Load categories error: $e');
    }
    notifyListeners();
  }

  /// Load products by category
  /// 
  /// NOTE: Network request - This calls the product service which would typically
  /// make a GET request to /products?category={category} endpoint
  Future<void> loadProductsByCategory(String category) async {
    _isLoading = true;
    _errorMessage = null;
    _selectedCategory = category;
    notifyListeners();

    try {
      _products = await _productService.getProductsByCategory(category);
    } catch (e) {
      _errorMessage = 'Failed to load products: ${e.toString()}';
      print('[ProductProvider] Load products by category error: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Clear selected category and load all products
  void resetCategory() {
    _selectedCategory = null;
    loadProducts();
  }

  /// Get product by ID
  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
