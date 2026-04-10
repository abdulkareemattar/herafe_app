import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';

class CraftsmanProfileScreen extends ConsumerWidget {
  const CraftsmanProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          loc.navProfile,
          style: TextStyle(color: AppTheme.textPrimary),
        ),
        backgroundColor: AppTheme.surface,
        elevation: 0,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => ref.read(authProvider.notifier).logout(),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: Text(
            'تسجيل الخروج',
            style: TextStyle(color: AppTheme.surface),
          ),
        ),
      ),
    );
  }
}
