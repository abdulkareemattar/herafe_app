import 'package:flutter/material.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';

import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';
import 'package:harafi/features/auth/presentation/providers/register_form_provider.dart';
import 'package:harafi/core/enums/user_role_enums.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

import 'package:harafi/shared/providers/cities_provider.dart';
import 'package:harafi/shared/widgets/loading_widget.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:harafi/shared/widgets/app_text_field.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  UserRole _selectedRole = UserRole.customer;

  void _onRegister() {
    final form = ref.read(registerFormProvider);
    if (form.valid) {
      ref
          .read(authProvider.notifier)
          .register(
            email: form.control('email').value as String,
            password: form.control('password').value as String,
            fullName: form.control('name').value as String,
            phone: form.control('phone').value as String,
            role: _selectedRole,
            city: form.control('city').value as String,
          );
    } else {
      form.markAllAsTouched();
    }
  }

  void _onRoleChanged(UserRole role) {
    setState(() => _selectedRole = role);
  }

  @override
  Widget build(BuildContext context) {
    final form = ref.watch(registerFormProvider);

    ref.listen(authProvider, (previous, next) {
      next.maybeMap(
        error: (e) {
          debugPrint('🚩 [UI Error] Registration Screen: ${e.message}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.message),
              backgroundColor: AppTheme.danger,
            ),
          );
        },
        authenticated: (state) {
          if (!state.user.isActive) {
            context.goNamed(
              AppRoutes.emailConfirmation.name,
              extra: form.control('email').value as String,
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
      appBar: SharedAppBar(
        title: context.loc.registerTitle,
        showBackButton: true,
        onBackPressed: () => context.go(AppRoutes.login.path),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: ReactiveForm(
            formGroup: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _RegisterHeader(),
                SizedBox(height: 32.h),
                _RoleSelection(
                  selectedRole: _selectedRole,
                  onRoleChanged: _onRoleChanged,
                ),
                SizedBox(height: 32.h),
                const _RegisterFields(),
                SizedBox(height: 20.h),
                const _PasswordField(),
                SizedBox(height: 20.h),
                const _CityDropdownField(),
                SizedBox(height: 40.h),
                _RegisterFooter(onRegister: _onRegister),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RegisterHeader extends StatelessWidget {
  const _RegisterHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.loc.registerTitle,
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
          textAlign: TextAlign.start,
        ),
        SizedBox(height: 8.h),
        Text(
          context.loc.registerSubtitle,
          style: context.textTheme.bodyLarge?.copyWith(
            color: AppTheme.textSecondary,
          ),
          textAlign: TextAlign.start,
        ),
      ],
    );
  }
}

class _RoleSelection extends StatelessWidget {
  final UserRole selectedRole;
  final ValueChanged<UserRole> onRoleChanged;

  const _RoleSelection({
    required this.selectedRole,
    required this.onRoleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoleCard(
            title: context.loc.customerRole,
            icon: Icons.person_outline_rounded,
            isSelected: selectedRole == UserRole.customer,
            onTap: () => onRoleChanged(UserRole.customer),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: _RoleCard(
            title: context.loc.craftsmanRole,
            icon: Icons.handyman_outlined,
            isSelected: selectedRole == UserRole.craftsman,
            onTap: () => onRoleChanged(UserRole.craftsman),
          ),
        ),
      ],
    );
  }
}

class _RegisterFields extends StatelessWidget {
  const _RegisterFields();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField<String>(
          formControlName: 'name',
          label: context.loc.nameLabel,
          hint: context.loc.nameHint,
          keyboardType: TextInputType.name,
          prefixIcon: const Icon(
            Icons.badge_outlined,
            color: AppTheme.textSecondary,
          ),
          validationMessages: {
            ValidationMessage.required: (error) => context.loc.nameHint,
            ValidationMessage.minLength: (error) =>
                context.loc.nameMinLengthError,
            'weakPassword': (error) => context.loc.weakPasswordError,
          },
        ),
        SizedBox(height: 20.h),
        AppTextField<String>(
          formControlName: 'phone',
          label: context.loc.phoneLabel,
          hint: context.loc.phoneHint,
          keyboardType: TextInputType.phone,
          prefixIcon: const Icon(
            Icons.phone_outlined,
            color: AppTheme.textSecondary,
          ),
          validationMessages: {
            ValidationMessage.required: (error) => context.loc.phoneHint,
            'invalidPhone': (error) => context.loc.invalidPhoneError,
          },
        ),
        SizedBox(height: 20.h),
        AppTextField<String>(
          formControlName: 'email',
          label: context.loc.emailLabel,
          hint: context.loc.emailHint,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: const Icon(
            Icons.email_outlined,
            color: AppTheme.textSecondary,
          ),
          validationMessages: {
            ValidationMessage.required: (error) => context.loc.emailHint,
            ValidationMessage.email: (error) => context.loc.invalidEmailError,
          },
        ),
      ],
    );
  }
}

class _PasswordField extends StatefulWidget {
  const _PasswordField();

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return AppTextField<String>(
      formControlName: 'password',
      label: context.loc.passwordLabel,
      hint: context.loc.passwordHint,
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
      validationMessages: {
        ValidationMessage.required: (error) => context.loc.passwordHint,
        ValidationMessage.minLength: (error) =>
            context.loc.passwordMinLengthError,
      },
    );
  }
}

class _CityDropdownField extends ConsumerWidget {
  const _CityDropdownField();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final citiesState = ref.watch(citiesProvider);

    return citiesState.when(
      data: (cities) {
        return ReactiveDropdownField<String>(
          formControlName: 'city',
          decoration: InputDecoration(
            labelText: context.loc.cityLabel,
            prefixIcon: const Icon(
              Icons.location_city_outlined,
              color: AppTheme.textSecondary,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppTheme.border, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppTheme.danger, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppTheme.danger, width: 1.5),
            ),
          ),
          items: cities.map((city) {
            return DropdownMenuItem<String>(value: city, child: Text(city));
          }).toList(),
        );
      },
      loading: () => LoadingWidget(height: 56.h),
      error: (e, st) => Text(
        context.loc.failedToLoadCities,
        style: context.textTheme.bodyMedium?.copyWith(color: AppTheme.danger),
      ),
    );
  }
}

class _RegisterFooter extends ConsumerWidget {
  final VoidCallback onRegister;

  const _RegisterFooter({required this.onRegister});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return Column(
      children: [
        ReactiveFormConsumer(
          builder: (context, formGroup, child) {
            return AppButton(
              text: context.loc.registerButton,
              isLoading: authState.maybeMap(
                loading: (_) => true,
                orElse: () => false,
              ),
              onPressed: onRegister,
            );
          },
        ),
        SizedBox(height: 24.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.loc.haveAccountQuestion,
              style: context.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            TextButton(
              onPressed: () => context.go(AppRoutes.login.path),
              child: Text(
                context.loc.loginNow,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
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
              style: context.textTheme.bodyMedium?.copyWith(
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
