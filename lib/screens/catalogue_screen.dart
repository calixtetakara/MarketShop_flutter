import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../data/repositories/product_repository.dart';
import '../data/api_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_modal.dart';

class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  final ProductRepository _productRepository = ProductRepository(ApiService());
  List<Product> _products = [];
  List<String> _categories = [];
  String _selectedCategory = 'all';
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final products = await _productRepository.getProducts();
      final categories = await _productRepository.getCategories();
      setState(() {
        _products = products;
        _categories = ['all', ...categories];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Erreur de chargement : $e';
        _isLoading = false;
      });
    }
  }

  List<Product> get _filteredProducts {
    if (_selectedCategory == 'all') return _products;
    return _products.where((p) => p.category == _selectedCategory).toList();
  }

  void _showProductModal(Product product) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    print("📱 OUVERTURE MODALE pour ${product.title}");
    showDialog(
      context: context,
      builder: (ctx) => ProductModal(
        product: product,
        onAddToCart: (quantity) {
          print("🛒 CALLBACK RECU - Ajout de ${product.title} x$quantity");
          cartProvider.addProduct(product, quantity);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${product.title} ajouté (x$quantity)')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_error!),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadData, child: const Text('Réessayer')),
          ],
        ),
      );
    }

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: _categories.map((cat) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FilterChip(
                  label: Text(cat == 'all' ? 'Tous' : cat),
                  selected: _selectedCategory == cat,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: _filteredProducts.length,
            itemBuilder: (ctx, i) => ProductCard(
              product: _filteredProducts[i],
              onTap: () => _showProductModal(_filteredProducts[i]),
            ),
          ),
        ),
      ],
    );
  }
}