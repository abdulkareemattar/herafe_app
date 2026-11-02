import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:harafi/core/constants/app_constants.dart';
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
    required String city,
  });

  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<void> logout();

  Future<void> resendConfirmationEmail({required String email});

  Future<void> resetPassword({required String email});

  Future<void> loginWithGoogle();

  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient _supabaseClient;

  AuthRemoteDataSourceImpl(this._supabaseClient);

  Future<UserModel> _fetchUserModel(User user) async {
    debugPrint('➡️ [DB API] Request: Fetch profile | userId: ${user.id}');
    try {
      final profile = await _supabaseClient
          .from('profiles')
          .select()
          .eq('id', user.id)
          .maybeSingle();
      if (profile != null) {
        debugPrint('✅ [DB API] Response: Profile found | data: $profile');
        final profileModel = UserModel.fromJson(profile);

        bool hasCraftsmanProfile = false;
        if (profileModel.role == UserRole.craftsman) {
          final craftsmanProfile = await _supabaseClient
              .from('craftsman_profiles')
              .select('id')
              .eq('user_id', user.id)
              .maybeSingle();
          hasCraftsmanProfile = craftsmanProfile != null;
        }

        // Supabase confirms email when emailConfirmedAt is not null
        // or we check if user has actual session / confirmed email
        return profileModel.copyWith(
          isActive: user.emailConfirmedAt != null,
          hasCraftsmanProfile: hasCraftsmanProfile,
        );
      }
      debugPrint(
        '⚠️ [DB API] Response: Profile not found for userId: ${user.id}',
      );
    } catch (e) {
      if (e is SocketException) {
        debugPrint('❌ [DB API] Error: SocketException (Network Error)');
        rethrow; // لا يمكن تجاهل أخطاء الاتصال بالإنترنت
      }
      debugPrint(
        '⚠️ [DB API] فشل جلب الملف الشخصي، الاعتماد على البيانات التعريفية: $e',
      );
    }

    final meta = user.userMetadata ?? {};
    debugPrint('ℹ️ [DB API] Fallback: Using JWT metadata | meta: $meta');

    final role = UserRole.fromString(meta['role']);
    bool hasCraftsmanProfile = false;
    if (role == UserRole.craftsman) {
      try {
        final craftsmanProfile = await _supabaseClient
            .from('craftsman_profiles')
            .select('id')
            .eq('user_id', user.id)
            .maybeSingle();
        hasCraftsmanProfile = craftsmanProfile != null;
      } catch (_) {}
    }

    return UserModel(
      id: user.id,
      phone: meta['phone'] ?? '',
      fullName: meta['full_name'] ?? 'مستخدم',
      role: role,
      isActive: user.emailConfirmedAt != null,
      hasCraftsmanProfile: hasCraftsmanProfile,
    );
  }

  @override
  Future<UserModel> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
    required String city,
  }) async {
    debugPrint(
      '➡️ [Auth API] Request: signUp | email: $email, role: ${role.name}, phone: $phone, city: $city',
    );

    final response = await _supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {
        'full_name': fullName,
        'phone': phone,
        'role': role.name,
        'city': city,
      },
    );

    if (response.user == null) {
      debugPrint('❌ [Auth API] Error: signUp response user is null');
      throw const AuthException('فشل إنشاء الحساب، يرجى المحاولة مرة أخرى.');
    }

    debugPrint(
      '✅ [Auth API] Response: signUp success | userId: ${response.user!.id}',
    );

    // After sign up, the DB trigger might not have finished.
    // Return a model based on requested data to avoid race conditions.
    return UserModel(
      id: response.user!.id,
      phone: phone,
      fullName: fullName,
      role: role,
      isActive:
          false, // الحساب غالباً يحتاج لتأكيد البريد الإلكتروني في البداية
    );
  }

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    debugPrint('➡️ [Auth API] Request: signInWithPassword | email: $email');

    final response = await _supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      debugPrint('❌ [Auth API] Error: signIn response user is null');
      throw const AuthException('بيانات الدخول غير صحيحة.');
    }

    debugPrint(
      '✅ [Auth API] Response: signIn success | userId: ${response.user!.id}',
    );

    return _fetchUserModel(response.user!);
  }

  @override
  Future<void> logout() async {
    debugPrint('➡️ [Auth API] Request: signOut');
    try {
      await _supabaseClient.auth.signOut().timeout(const Duration(seconds: 3));
    } catch (_) {
      try {
        await _supabaseClient.auth.signOut(scope: SignOutScope.local);
      } catch (_) {}
    }
    debugPrint('✅ [Auth API] Response: signOut success');
  }

  @override
  Future<void> resendConfirmationEmail({required String email}) async {
    debugPrint(
      '➡️ [Auth API] Request: resendConfirmationEmail | email: $email',
    );
    await _supabaseClient.auth.resend(type: OtpType.signup, email: email);
  }

  @override
  Future<void> resetPassword({required String email}) async {
    debugPrint('➡️ [Auth API] Request: resetPassword | email: $email');
    await _supabaseClient.auth.resetPasswordForEmail(email);
  }

  @override
  Future<void> loginWithGoogle() async {
    debugPrint('➡️ [Auth API] Request: loginWithGoogle');
    await _supabaseClient.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: AppConstants.googleOAuthRedirectUrl,
    );
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    debugPrint('➡️ [Auth API] Request: getCurrentUser');
    final user = _supabaseClient.auth.currentUser;
    if (user == null) {
      debugPrint('ℹ️ [Auth API] Response: No current user session found');
      return null;
    }
    debugPrint(
      '✅ [Auth API] Response: User session found | userId: ${user.id}',
    );
    return _fetchUserModel(user);
  }
}
