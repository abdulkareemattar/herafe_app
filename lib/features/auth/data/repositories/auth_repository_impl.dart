import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:harafi/core/errors/failures.dart';
import 'package:harafi/core/errors/exceptions.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

import 'package:harafi/features/auth/domain/entities/user_entity.dart';
import 'package:harafi/features/auth/domain/repositories/auth_repository.dart';
import 'package:harafi/features/auth/data/datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  Future<Either<Failure, T>> _handleExceptions<T>(
    Future<T> Function() action,
    String defaultErrorMessage,
  ) async {
    try {
      return Right(await action());
    } on supabase.AuthException catch (e) {
      return Left(ServerFailure(_mapAuthErrorMessage(e.message)));
    } on AuthException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(defaultErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) {
    return _handleExceptions(() async {
      final userModel = await remoteDataSource.loginWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userModel.toEntity();
    }, 'حدث خطأ غير متوقع أثناء تسجيل الدخول.');
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required UserRole role,
    required String city,
  }) {
    return _handleExceptions(() async {
      final userModel = await remoteDataSource.registerWithEmailAndPassword(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
        role: role,
        city: city,
      );
      return userModel.toEntity();
    }, 'حدث خطأ غير متوقع أثناء إنشاء الحساب.');
  }

  @override
  Future<Either<Failure, void>> logout() {
    return _handleExceptions(
      () => remoteDataSource.logout(),
      'فشل تسجيل الخروج، يرجى المحاولة لاحقاً.',
    );
  }

  @override
  Future<Either<Failure, void>> resendConfirmationEmail({
    required String email,
  }) {
    return _handleExceptions(
      () => remoteDataSource.resendConfirmationEmail(email: email),
      'فشل إعادة إرسال رابط التأكيد.',
    );
  }

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) {
    return _handleExceptions(
      () => remoteDataSource.resetPassword(email: email),
      'فشل إرسال رابط إعادة تعيين كلمة المرور.',
    );
  }

  @override
  Future<Either<Failure, void>> loginWithGoogle() {
    return _handleExceptions(
      () => remoteDataSource.loginWithGoogle(),
      'حدث خطأ أثناء محاولة تسجيل الدخول عبر جوجل.',
    );
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() {
    return _handleExceptions(() async {
      final userModel = await remoteDataSource.getCurrentUser();
      return userModel?.toEntity();
    }, 'فشل في جلب بيانات المستخدم.');
  }

  String _mapAuthErrorMessage(String message) {
    if (message.contains('Invalid login credentials')) {
      return 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
    } else if (message.contains('User already registered')) {
      return 'هذا البريد الإلكتروني مسجل مسبقاً.';
    } else if (message.contains('Email not confirmed')) {
      return 'يرجى تأكيد بريدك الإلكتروني لتتمكن من الدخول.';
    } else if (message.contains('Password is too short')) {
      return 'كلمة المرور ضعيفة جداً، يرجى اختيار كلمة أطول.';
    } else if (message.contains('network') || message.contains('socket')) {
      return 'تعذر الاتصال بالخادم، يرجى التحقق من الإنترنت.';
    } else if (message.contains('rate limit')) {
      return 'تم محاولة الدخول عدة مرات بشكل خاطئ، يرجى المحاولة لاحقاً.';
    }
    return 'حدث خطأ في المصادقة: $message';
  }
}
