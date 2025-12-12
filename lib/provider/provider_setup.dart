import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mart_mob/provider/product_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_manager.dart';
import '../ui/auth/data/auth_repository.dart';
import '../ui/home/data/product_repository.dart';
import 'auth_provider.dart';
import 'cart_provider.dart';
import 'order_provider.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final apiServiceProvider = Provider<ApiService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ApiService(prefs);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  return AuthRepository(apiService, prefs);
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return ProductRepository(apiService);
});

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((
  ref,
) {
  final repository = ref.watch(productRepositoryProvider);
  return ProductNotifier(repository);
});

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});

final orderProvider = StateNotifierProvider<OrderNotifier, OrderState>((ref) {
  return OrderNotifier();
});
