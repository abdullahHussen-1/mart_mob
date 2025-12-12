import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../api/api_exception.dart';
import '../../../api/api_manager.dart';
import '../../../model/response_user.dart';
import '../../../utils/app_constants.dart';

class AuthRepository {
  final ApiService _apiService;
  final SharedPreferences _prefs;

  AuthRepository(this._apiService, this._prefs);

  Future<User?> getCurrentUser() async {
    final userJson = _prefs.getString(AppConstants.userKey);
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  Future<User> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      final token = response.data['token'];
      final user = User.fromJson(response.data['user']);

      await _prefs.setString(AppConstants.tokenKey, token);
      await _prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

      return user;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<User> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    try {
      final response = await _apiService.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      final token = response.data['token'];
      final user = User.fromJson(response.data['user']);

      await _prefs.setString(AppConstants.tokenKey, token);
      await _prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

      return user;
    } on DioException catch (e) {
      throw AppException.fromDioError(e);
    }
  }

  Future<void> logout() async {
    await _prefs.remove(AppConstants.tokenKey);
    await _prefs.remove(AppConstants.userKey);
  }

  // Mock login for development
  Future<User> mockLogin(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      throw AppException('Please enter email and password');
    }

    final user = User(
      id: '1',
      name: 'Ahmed Hassan',
      email: email,
      phone: '+20123456789',
      avatar: 'https://i.pravatar.cc/150?img=1',
    );

    await _prefs.setString(AppConstants.tokenKey, 'mock_token_12345');
    await _prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

    return user;
  }

  // Mock register for development
  Future<User> mockRegister({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      throw AppException('Please fill all fields');
    }

    final user = User(
      id: '1',
      name: name,
      email: email,
      phone: phone,
      avatar: 'https://i.pravatar.cc/150?img=1',
    );

    await _prefs.setString(AppConstants.tokenKey, 'mock_token_12345');
    await _prefs.setString(AppConstants.userKey, json.encode(user.toJson()));

    return user;
  }
}
