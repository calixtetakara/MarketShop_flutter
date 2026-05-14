import '../api_service.dart';
import '../../models/product.dart';

class ProductRepository {
  final ApiService apiService;

  ProductRepository(this.apiService);

  Future<List<Product>> getProducts() => apiService.fetchProducts();
  Future<List<String>> getCategories() => apiService.fetchCategories();
  Future<List<Product>> getProductsByCategory(String category) => apiService.fetchProductsByCategory(category);
}