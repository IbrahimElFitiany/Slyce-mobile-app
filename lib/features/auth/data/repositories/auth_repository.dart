import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/features/auth/domain/models/auth_tokens.dart';
import 'package:slyce/features/auth/domain/models/current_user.dart';
import 'package:slyce/shared/api_client.dart';
import 'package:slyce/shared/storage/token_storage.dart';


class AuthRepository {

  final Dio _apiClient;
  final TokenStorage _tokenStorage;

  new ({required this._apiClient , required this._tokenStorage});
  
  Future<CurrentUser> login({required String email, required String password }) async {

    final response = await _apiClient.post('/auth/login',
      data: {
        'email': email,
        'password': password,
      },
      options: Options( headers: {'X-Client-Type': 'mobile'})
    );
    
    final tokens = AuthTokens.fromJson(response.data);
    final user = CurrentUser.fromJson(response.data['user'] as Map<String, dynamic>);
    
    await _tokenStorage.saveTokens(access: tokens.accessToken, refresh: tokens.refreshToken);
    
    return user;
  }

  Future<CurrentUser> getCurrentUser() async {
    final response = await _apiClient.get('/auth/me');

    return CurrentUser.fromJson(response.data);
  }

  Future<void> logout() async {
    await _apiClient.post('/logout');
    _tokenStorage.clear();
  }

}

final authRepositoryProvider = Provider((ref) {
 return AuthRepository(
    apiClient: ref.read(apiClientProvider), 
    tokenStorage: ref.read(tokenStorageProvider)
  );
});