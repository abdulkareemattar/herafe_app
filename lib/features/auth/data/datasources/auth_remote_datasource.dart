import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:harafi/features/auth/data/models/user_model.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
  });

  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _supabaseClient;

  AuthRemoteDataSourceImpl(this._supabaseClient);

  @override
  Future<UserModel> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
  }) async {
    // 1. Create Auth User
    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'full_name': fullName,
        'phone': phone,
        'role': role.name,
      },
    );

    if (response.user == null) {
      throw const AuthException('Failed to create an account.');
    }

    // 2. Fetch the created Profile from the "profiles" or "users" table
    // Assumes there's a database trigger auto-creating rows, 
    // or we fetch user metadata if directly mapping from auth metadata.
    // For simplicity, we return metadata mapped to UserModel.
    return UserModel(
      id: response.user!.id,
      phone: phone,
      fullName: fullName,
      role: role,
      isActive: true,
    );
  }

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final response = await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw const AuthException('Invalid login credentials.');
    }

    // Retrieve rich profile from public.profiles table (assume it exists)
    final profileData = await _supabaseClient
        .from('profiles')
        .select()
        .eq('id', response.user!.id)
        .maybeSingle();

    if (profileData != null) {
      return UserModel.fromJson(profileData);
    }

    // Fallback: Use JWT metadata
    final metadata = response.user!.userMetadata ?? {};
    return UserModel(
      id: response.user!.id,
      phone: metadata['phone'] ?? '',
      fullName: metadata['full_name'],
      role: _roleFromString(metadata['role']),
    );
  }

  @override
  Future<void> logout() async {
    await _supabaseClient.auth.signOut();
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final currentUser = _supabaseClient.auth.currentUser;
    if (currentUser == null) return null;

    final profileData = await _supabaseClient
        .from('profiles')
        .select()
        .eq('id', currentUser.id)
        .maybeSingle();

    if (profileData != null) {
      return UserModel.fromJson(profileData);
    }
    
    // Fallback metadata mapping
    final metadata = currentUser.userMetadata ?? {};
    return UserModel(
        id: currentUser.id,
        phone: metadata['phone'] ?? '',
        fullName: metadata['full_name'],
        role: _roleFromString(metadata['role']),
    );
  }

  UserRole _roleFromString(String? role) {
    switch (role?.toLowerCase()) {
      case 'craftsman':
        return UserRole.craftsman;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.customer;
    }
  }
}
