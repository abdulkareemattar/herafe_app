import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:harafi/core/theme/app_theme.dart';

class CraftsmanOrdersScreen extends ConsumerWidget {
  const CraftsmanOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('الطلبات', style: TextStyle(color: AppTheme.textPrimary)),
        backgroundColor: AppTheme.surface,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'طلبات العمل الحالية',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      ),
    );
  }
}

