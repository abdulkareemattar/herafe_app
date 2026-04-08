import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';

import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

import 'package:harafi/core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';

import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  String _selectedRole = 'customer'; // default

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onRegister() {
    if (_formKey.currentState!.validate()) {
      ref
          .read(authProvider.notifier)
          .register(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
            fullName: _nameController.text.trim(),
            phone: _phoneController.text.trim(),
            role: _selectedRole == 'craftsman'
                ? UserRole.craftsman
                : UserRole.customer,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('❌ [UI Error] Registration Screen: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
        orElse: () {},
      );

      next.maybeMap(
        authenticated: (state) {
          if (!state.user.isActive) {
            context.goNamed(
              AppRoutes.emailConfirmation.name,
              extra: _emailController.text.trim(),
            );
          } else {
            context.go(AppRoutes.home.path);
          }
        },
        orElse: () {},
      );
    });

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppTheme.textPrimary,
          ),
          onPressed: () => context.go(AppRoutes.login.path),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Details
                Text(
                  loc.registerTitle,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 8.h),
                Text(
                  loc.registerSubtitle,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 32.h),

                // Role Selection
                Row(
                  children: [
                    Expanded(
                      child: _RoleCard(
                        title: loc.customerRole,
                        icon: Icons.person_outline_rounded,
                        isSelected: _selectedRole == 'customer',
                        onTap: () => setState(() => _selectedRole = 'customer'),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: _RoleCard(
                        title: loc.craftsmanRole,
                        icon: Icons.handyman_outlined,
                        isSelected: _selectedRole == 'craftsman',
                        onTap: () =>
                            setState(() => _selectedRole = 'craftsman'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32.h),

                // Fields
                AppTextField(
                  controller: _nameController,
                  label: loc.nameLabel,
                  hint: loc.nameHint,
                  keyboardType: TextInputType.name,
                  prefixIcon: const Icon(
                    Icons.badge_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.nameHint;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField(
                  controller: _phoneController,
                  label: loc.phoneLabel,
                  hint: loc.phoneHint,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(
                    Icons.phone_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return loc.phoneHint;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField(
                  controller: _emailController,
                  label: loc.emailLabel,
                  hint: loc.emailHint,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: AppTheme.textSecondary,
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !value.contains('@')) {
                      return loc.emailHint;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                AppTextField(
                  controller: _passwordController,
                  label: loc.passwordLabel,
                  hint: loc.passwordHint,
                  isPassword: _obscurePassword,
                  prefixIcon: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppTheme.textSecondary,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppTheme.textSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 6) {
                      return loc.passwordHint;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 40.h),

                // Register Button
                AppButton(
                  text: loc.registerButton,
                  isLoading: authState.maybeMap(
                    loading: (_) => true,
                    orElse: () => false,
                  ),
                  onPressed: _onRegister,
                ),
                SizedBox(height: 24.h),

                // Footer (Login link)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      loc.haveAccountQuestion,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.login.path),
                      child: Text(
                        loc.loginNow,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primary.withValues(alpha: 0.1)
              : AppTheme.surface,
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.border,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32.r,
              color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
