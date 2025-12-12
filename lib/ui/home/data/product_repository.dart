import 'package:dio/dio.dart';

import '../../../api/api_exception.dart';
import '../../../api/api_manager.dart';
import '../../../model/response_category.dart';
import '../../../model/response_product.dart';

class ProductRepository {
  final ApiService _apiService;

  ProductRepository(this._apiService);

  Future<List<Category>> getCategories() async {
    try {
      final response = await _apiService.get('/categories');
      return (response.data as List)
          .map((json) => Category.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<List<Product>> getProducts({
    String? categoryId,
    String? search,
  }) async {
    try {
      final response = await _apiService.get(
        '/products',
        queryParameters: {
          if (categoryId != null) 'category_id': categoryId,
          if (search != null) 'search': search,
        },
      );
      return (response.data as List)
          .map((json) => Product.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<Product> getProductById(String id) async {
    try {
      final response = await _apiService.get('/products/$id');
      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  // Mock data for development
  List<Category> getMockCategories() {
    return [
      const Category(
        id: '1',
        name: 'Fruits',
        image:
            'https://images.unsplash.com/photo-1610832958506-aa56368176cf?w=400',
      ),
      const Category(
        id: '2',
        name: 'Vegetables',
        image:
            'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=400',
      ),
      const Category(
        id: '3',
        name: 'Dairy',
        image:
            'https://images.unsplash.com/photo-1628088062854-d1870b4553da?w=400',
      ),
      const Category(
        id: '4',
        name: 'Meat',
        image:
            'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=400',
      ),
      const Category(
        id: '5',
        name: 'Bakery',
        image:
            'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400',
      ),
      const Category(
        id: '6',
        name: 'Beverages',
        image:
            'https://images.unsplash.com/photo-1546171753-97d7676e4602?w=400',
      ),
    ];
  }

  List<Product> getMockProducts({String? categoryId}) {
    final allProducts = [
      const Product(
        id: '1',
        name: 'Fresh Apples',
        description: 'Sweet and crispy red apples',
        price: 3.99,
        image:
            'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400',
        categoryId: '1',
        rating: 4.5,
        stock: 50,
        unit: 'kg',
      ),
      const Product(
        id: '2',
        name: 'Bananas',
        description: 'Ripe yellow bananas',
        price: 2.49,
        image:
            'https://images.unsplash.com/photo-1603833665858-e61d17a86224?w=400',
        categoryId: '1',
        rating: 4.7,
        stock: 100,
        unit: 'kg',
      ),
      const Product(
        id: '3',
        name: 'Oranges',
        description: 'Fresh juicy oranges',
        price: 4.99,
        image:
            'https://images.unsplash.com/photo-1547514701-42782101795e?w=400',
        categoryId: '1',
        rating: 4.3,
        stock: 75,
        unit: 'kg',
      ),
      const Product(
        id: '4',
        name: 'Tomatoes',
        description: 'Fresh red tomatoes',
        price: 3.49,
        image:
            'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=400',
        categoryId: '2',
        rating: 4.6,
        stock: 60,
        unit: 'kg',
      ),
      const Product(
        id: '5',
        name: 'Carrots',
        description: 'Organic carrots',
        price: 2.99,
        image:
            'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=400',
        categoryId: '2',
        rating: 4.4,
        stock: 80,
        unit: 'kg',
      ),
      const Product(
        id: '6',
        name: 'Potatoes',
        description: 'Fresh potatoes',
        price: 1.99,
        image:
            'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=400',
        categoryId: '2',
        rating: 4.2,
        stock: 120,
        unit: 'kg',
      ),
      const Product(
        id: '7',
        name: 'Fresh Milk',
        description: 'Full cream milk',
        price: 4.50,
        image:
            'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400',
        categoryId: '3',
        rating: 4.8,
        stock: 40,
        unit: 'L',
      ),
      const Product(
        id: '8',
        name: 'Cheese',
        description: 'Cheddar cheese',
        price: 6.99,
        image:
            'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=400',
        categoryId: '3',
        rating: 4.7,
        stock: 30,
        unit: 'kg',
      ),
      const Product(
        id: '9',
        name: 'Chicken Breast',
        description: 'Fresh chicken breast',
        price: 8.99,
        image:
            'https://images.unsplash.com/photo-1604503468506-a8da13d82791?w=400',
        categoryId: '4',
        rating: 4.6,
        stock: 25,
        unit: 'kg',
      ),
      const Product(
        id: '10',
        name: 'Beef Steak',
        description: 'Premium beef steak',
        price: 15.99,
        image:
            'https://images.unsplash.com/photo-1588347818036-e69b7f7b61c7?w=400',
        categoryId: '4',
        rating: 4.9,
        stock: 15,
        unit: 'kg',
      ),
      const Product(
        id: '11',
        name: 'White Bread',
        description: 'Fresh baked bread',
        price: 2.50,
        image:
            'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400',
        categoryId: '5',
        rating: 4.5,
        stock: 50,
        unit: 'piece',
      ),
      const Product(
        id: '12',
        name: 'Croissants',
        description: 'Butter croissants',
        price: 5.99,
        image:
            'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400',
        categoryId: '5',
        rating: 4.8,
        stock: 30,
        unit: 'pack',
      ),
    ];

    if (categoryId != null) {
      return allProducts.where((p) => p.categoryId == categoryId).toList();
    }
    return allProducts;
  }
}
