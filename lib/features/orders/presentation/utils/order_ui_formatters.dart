import 'package:intl/intl.dart';

class OrderUiFormatters {
  static final NumberFormat _decimalFormat = NumberFormat.decimalPattern('ar');

  static String formatArabicDate(
    DateTime date, {
    bool includeYear = false,
  }) {
    final pattern = includeYear ? 'EEEE d MMMM y' : 'EEEE d MMMM';
    return DateFormat(pattern, 'ar').format(date);
  }

  static String formatCurrency(num? amount) {
    if (amount == null) return '';
    return '${_decimalFormat.format(amount.round())} ل.س';
  }

  static String formatRelativeTime(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inSeconds < 60) {
      return 'منذ لحظات';
    }
    if (diff.inMinutes < 60) {
      final minutes = diff.inMinutes;
      if (minutes == 1) return 'منذ دقيقة';
      return 'منذ ${_decimalFormat.format(minutes)} دقيقة';
    }
    if (diff.inHours < 24) {
      final hours = diff.inHours;
      if (hours == 1) return 'منذ ساعة';
      return 'منذ ${_decimalFormat.format(hours)} ساعة';
    }

    final days = diff.inDays;
    if (days == 1) return 'منذ يوم';
    return 'منذ ${_decimalFormat.format(days)} يوم';
  }

  static String formatElapsed(DateTime startTime) {
    final diff = DateTime.now().difference(startTime);

    if (diff.inMinutes < 1) {
      return 'لحظات';
    }

    if (diff.inHours < 1) {
      final minutes = diff.inMinutes;
      if (minutes == 1) return 'دقيقة واحدة';
      return '${_decimalFormat.format(minutes)} دقيقة';
    }

    if (diff.inDays < 1) {
      final hours = diff.inHours;
      final minutes = diff.inMinutes.remainder(60);
      if (minutes == 0) {
        return '${_decimalFormat.format(hours)} ساعة';
      }
      return '${_decimalFormat.format(hours)} ساعة و ${_decimalFormat.format(minutes)} دقيقة';
    }

    final days = diff.inDays;
    final hours = diff.inHours.remainder(24);
    if (hours == 0) {
      return '${_decimalFormat.format(days)} يوم';
    }
    return '${_decimalFormat.format(days)} يوم و ${_decimalFormat.format(hours)} ساعة';
  }

  static String normalizeForWhatsApp(String? phone) {
    if (phone == null || phone.trim().isEmpty) return '';

    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return '';

    if (digits.startsWith('963')) {
      return digits;
    }

    final withoutZero = digits.startsWith('0') ? digits.substring(1) : digits;
    return '963$withoutZero';
  }

  static String firstLetter(String? name) {
    final value = (name ?? '').trim();
    if (value.isEmpty) return 'ح';
    return value.substring(0, 1);
  }
}
