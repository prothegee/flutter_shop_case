import '../models/models.dart';

/// Product Service
/// 
/// NOTE: Network request implementation - This service handles product data operations.
/// Currently using temporary local data. In production, this should fetch from a backend API.
class ProductService {
  // NOTE: Placeholder API URL - update with actual backend
  // static const String _baseUrl = 'https://api.example.com';

  /// NOTE: Network request - This would typically make a GET request to /products endpoint
  /// TODO: Implement actual API call to fetch products from backend
  Future<List<ProductModel>> getProducts() async {
    // NOTE: Network request simulation - In production, this should be:
    // final response = await http.get(Uri.parse('$_baseUrl/products'));
    // final List<dynamic> json = jsonDecode(response.body);
    // return json.map((item) => ProductModel.fromJson(item)).toList();
    
    // Return temporary data for now
    return _getMockProducts();
  }

  /// NOTE: Network request - This would typically make a GET request to /products/popular endpoint
  /// TODO: Implement actual API call to fetch popular products from backend
  Future<List<ProductModel>> getPopularProducts() async {
    // NOTE: Network request simulation - In production, this should be:
    // final response = await http.get(Uri.parse('$_baseUrl/products/popular'));
    
    final allProducts = await getProducts();
    return allProducts.where((p) => p.isPopular).toList();
  }

  /// NOTE: Network request - This would typically make a GET request to /products?category={category} endpoint
  /// TODO: Implement actual API call to fetch products by category from backend
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    // NOTE: Network request simulation - In production, this should be:
    // final response = await http.get(Uri.parse('$_baseUrl/products?category=$category'));
    
    final allProducts = await getProducts();
    return allProducts.where((p) => p.category.toLowerCase() == category.toLowerCase()).toList();
  }

  /// Get all available categories
  /// NOTE: Network request - This would typically make a GET request to /categories endpoint
  /// TODO: Implement actual API call to fetch categories from backend
  Future<List<String>> getCategories() async {
    // NOTE: Network request simulation - In production, this should be:
    // final response = await http.get(Uri.parse('$_baseUrl/categories'));
    
    final allProducts = await getProducts();
    final categories = allProducts.map((p) => p.category).toSet().toList();
    return categories;
  }

  /// Mock product data - Temporary implementation
  /// NOTE: This data can be fetched from API - replace with actual backend call
  List<ProductModel> _getMockProducts() {
    return [
      ProductModel(
        id: '1',
        name: 'Wireless Headphones',
        description: 'Premium noise-cancelling wireless headphones with 30-hour battery life',
        price: 199.99,
        category: 'Electronics',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: true,
        stock: 50,
        rating: 4.5,
        reviewCount: 128,
      ),
      ProductModel(
        id: '2',
        name: 'Smart Watch',
        description: 'Feature-rich smartwatch with health monitoring and GPS',
        price: 299.99,
        category: 'Electronics',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: true,
        stock: 30,
        rating: 4.3,
        reviewCount: 95,
      ),
      ProductModel(
        id: '3',
        name: 'Running Shoes',
        description: 'Lightweight and comfortable running shoes for all terrains',
        price: 129.99,
        category: 'Sports',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: true,
        stock: 100,
        rating: 4.7,
        reviewCount: 210,
      ),
      ProductModel(
        id: '4',
        name: 'Yoga Mat',
        description: 'Non-slip yoga mat with carrying strap',
        price: 49.99,
        category: 'Sports',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: false,
        stock: 150,
        rating: 4.2,
        reviewCount: 75,
      ),
      ProductModel(
        id: '5',
        name: 'Coffee Maker',
        description: 'Automatic drip coffee maker with programmable timer',
        price: 89.99,
        category: 'Home',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: true,
        stock: 45,
        rating: 4.6,
        reviewCount: 180,
      ),
      ProductModel(
        id: '6',
        name: 'Backpack',
        description: 'Durable water-resistant backpack with laptop compartment',
        price: 79.99,
        category: 'Accessories',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: false,
        stock: 80,
        rating: 4.4,
        reviewCount: 62,
      ),
      ProductModel(
        id: '7',
        name: 'Desk Lamp',
        description: 'LED desk lamp with adjustable brightness and color temperature',
        price: 39.99,
        category: 'Home',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: false,
        stock: 120,
        rating: 4.1,
        reviewCount: 45,
      ),
      ProductModel(
        id: '8',
        name: 'Bluetooth Speaker',
        description: 'Portable waterproof Bluetooth speaker with 12-hour battery',
        price: 69.99,
        category: 'Electronics',
        imageUrl: 'https://via.placeholder.com/300',
        isPopular: true,
        stock: 65,
        rating: 4.5,
        reviewCount: 156,
      ),
    ];
  }
}
