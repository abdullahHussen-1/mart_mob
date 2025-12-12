import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/response_category.dart';
import '../model/response_product.dart';
import '../ui/home/data/product_repository.dart';

class ProductState {
  final List<Category> categories;
  final List<Product> products;
  final List<Product> filteredProducts;
  final String? selectedCategoryId;
  final String searchQuery;
  final bool isLoading;
  final String? error;

  const ProductState({
    this.categories = const [],
    this.products = const [],
    this.filteredProducts = const [],
    this.selectedCategoryId,
    this.searchQuery = '',
    this.isLoading = false,
    this.error,
  });

  ProductState copyWith({
    List<Category>? categories,
    List<Product>? products,
    List<Product>? filteredProducts,
    String? selectedCategoryId,
    String? searchQuery,
    bool? isLoading,
    String? error,
  }) {
    return ProductState(
      categories: categories ?? this.categories,
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductRepository _repository;

  ProductNotifier(this._repository) : super(const ProductState()) {
    loadData();
  }

  Future<void> loadData() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      // Use mock data for development
      final categories = _repository.getMockCategories();
      final products = _repository.getMockProducts();
      state = state.copyWith(
        categories: categories,
        products: products,
        filteredProducts: products,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void selectCategory(String? categoryId) {
    if (categoryId == state.selectedCategoryId) {
      state = state.copyWith(
        selectedCategoryId: null,
        filteredProducts: state.products,
      );
    } else {
      final filtered = categoryId == null
          ? state.products
          : state.products.where((p) => p.categoryId == categoryId).toList();
      state = state.copyWith(
        selectedCategoryId: categoryId,
        filteredProducts: filtered,
      );
    }
  }

  void searchProducts(String query) {
    state = state.copyWith(searchQuery: query);

    if (query.isEmpty) {
      final filtered = state.selectedCategoryId == null
          ? state.products
          : state.products
                .where((p) => p.categoryId == state.selectedCategoryId)
                .toList();
      state = state.copyWith(filteredProducts: filtered);
    } else {
      var filtered = state.products
          .where(
            (p) =>
                p.name.toLowerCase().contains(query.toLowerCase()) ||
                p.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();

      if (state.selectedCategoryId != null) {
        filtered = filtered
            .where((p) => p.categoryId == state.selectedCategoryId)
            .toList();
      }

      state = state.copyWith(filteredProducts: filtered);
    }
  }

  Product? getProductById(String id) {
    try {
      return state.products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}
