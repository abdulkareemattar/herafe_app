import 'package:flutter/material.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/enums/status_enums.dart';

// ---------------------------------------------------------------------------
// BuildContext Extensions (Shortcuts for UI)
// ---------------------------------------------------------------------------
extension BuildContextX on BuildContext {
  /// للوصول السريع لملف الترجمة بدون الكود الطويل
  /// بدلاً من: `AppLocalizations.of(context)!.title`
  /// استخدم فقط: `context.loc.title`
  AppLocalizations get loc => AppLocalizations.of(this)!;

  /// Theme shortcut
  ThemeData get theme => Theme.of(this);

  /// TextTheme shortcut
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Screen Dimensions
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;
}

// ---------------------------------------------------------------------------
// String Extensions (Text Operations)
// ---------------------------------------------------------------------------
extension StringX on String {
  /// تحويل أول حرف في الكلمة إلى حرف كبير (مفيد في الأسماء الانجليزية)
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// إزالة المسافات الزائدة من البداية والنهاية وبين الكلمات
  String get cleanSpaces => trim().replaceAll(RegExp(r'\s+'), ' ');
}

// ---------------------------------------------------------------------------
// Enums Extensions (Status Translating & Coloring)
// ---------------------------------------------------------------------------

extension OrderStatusX on OrderStatus {
  String label(BuildContext context) {
    final l10n = context.loc;
    switch (this) {
      case OrderStatus.pending:
        return l10n.statusPending;
      case OrderStatus.accepted:
        return l10n.statusAccepted;
      case OrderStatus.inProgress:
        return l10n.statusInProgress;
      case OrderStatus.completed:
        return l10n.statusCompleted;
      case OrderStatus.cancelled:
        return l10n.statusCancelled;
      case OrderStatus.rejected:
        return l10n.statusRejected;
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.accepted:
        return AppTheme.primary;
      case OrderStatus.inProgress:
        return AppTheme.secondary;
      case OrderStatus.completed:
        return AppTheme.success;
      case OrderStatus.cancelled:
      case OrderStatus.rejected:
        return AppTheme.danger;
    }
  }
}

extension VerificationStatusX on VerificationStatus {
  String label(BuildContext context) {
    final l10n = context.loc;
    switch (this) {
      case VerificationStatus.unverified:
        return l10n.verifyUnverified;
      case VerificationStatus.pending:
        return l10n.verifyPending;
      case VerificationStatus.verified:
        return l10n.verifyVerified;
      case VerificationStatus.rejected:
        return l10n.verifyRejected;
    }
  }

  Color get color {
    switch (this) {
      case VerificationStatus.unverified:
        return AppTheme.textHint;
      case VerificationStatus.pending:
        return Colors.orange;
      case VerificationStatus.verified:
        return AppTheme.success;
      case VerificationStatus.rejected:
        return AppTheme.danger;
    }
  }
}

extension NullableStringUrlX on String? {
  bool get isValidSupabaseUrl {
    final s = this;
    if (s == null) return false;
    if (s.isEmpty) return false;
    if (!s.startsWith('http')) return false;
    if (!s.contains('supabase.co')) return false;
    return true;
  }
}
