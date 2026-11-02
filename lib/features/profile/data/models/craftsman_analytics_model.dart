import 'dart:convert';

import '../../domain/entities/craftsman_analytics_entity.dart';

class DailyEarningsPointModel {
  final DateTime date;
  final double amount;

  const DailyEarningsPointModel({required this.date, required this.amount});

  factory DailyEarningsPointModel.fromJson(Map<String, dynamic> json) {
    final rawDate = json['date'] ?? json['day'];
    final parsedDate = _parseDate(rawDate);

    return DailyEarningsPointModel(
      date: parsedDate,
      amount: _toDouble(json['amount']),
    );
  }

  DailyEarningsPointEntity toEntity() {
    return DailyEarningsPointEntity(date: date, amount: amount);
  }

  static DateTime _parseDate(dynamic rawDate) {
    if (rawDate is String && rawDate.isNotEmpty) {
      final parsed = DateTime.tryParse(rawDate);
      if (parsed != null) {
        return parsed;
      }

      final dayIndex = int.tryParse(rawDate);
      if (dayIndex != null) {
        final now = DateTime.now();
        return DateTime(now.year, now.month, dayIndex.clamp(1, 31));
      }
    }

    if (rawDate is num) {
      final now = DateTime.now();
      return DateTime(now.year, now.month, rawDate.toInt().clamp(1, 31));
    }

    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }
}

class CraftsmanAnalyticsModel {
  final double currentMonthEarnings;
  final double growthPercentage;
  final double completionRate;
  final double repeatCustomersPercentage;
  final double pendingRevenue;
  final List<DailyEarningsPointModel> dailyEarnings;

  const CraftsmanAnalyticsModel({
    required this.currentMonthEarnings,
    required this.growthPercentage,
    required this.completionRate,
    required this.repeatCustomersPercentage,
    required this.pendingRevenue,
    required this.dailyEarnings,
  });

  factory CraftsmanAnalyticsModel.fromRpc(dynamic raw) {
    final json = _normalizeRaw(raw);
    final rawDaily = json['daily_earnings_array'] ?? json['daily_chart_data'];
    final dailyList =
        _normalizeList(rawDaily).map(DailyEarningsPointModel.fromJson).toList()
          ..sort((a, b) => a.date.compareTo(b.date));

    return CraftsmanAnalyticsModel(
      currentMonthEarnings: _readNumber(json, const [
        'current_month_earnings',
        'total_earnings',
      ]),
      growthPercentage: _readNumber(json, const [
        'growth_percentage',
        'growth_rate',
      ]),
      completionRate: _readNumber(json, const ['completion_rate']),
      repeatCustomersPercentage: _readNumber(json, const [
        'repeat_customers_percentage',
        'loyalty_rate',
      ]),
      pendingRevenue: _readNumber(json, const ['pending_revenue']),
      dailyEarnings: dailyList,
    );
  }

  CraftsmanAnalyticsEntity toEntity() {
    return CraftsmanAnalyticsEntity(
      currentMonthEarnings: currentMonthEarnings,
      growthPercentage: growthPercentage,
      completionRate: completionRate,
      repeatCustomersPercentage: repeatCustomersPercentage,
      pendingRevenue: pendingRevenue,
      dailyEarnings: dailyEarnings.map((item) => item.toEntity()).toList(),
    );
  }

  static List<Map<String, dynamic>> _normalizeList(dynamic rawList) {
    if (rawList is List) {
      return rawList
          .whereType<Map>()
          .map(
            (item) => item.map((key, value) => MapEntry(key.toString(), value)),
          )
          .toList();
    }

    return const <Map<String, dynamic>>[];
  }

  static Map<String, dynamic> _normalizeRaw(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }

    if (raw is Map) {
      return raw.map((key, value) => MapEntry(key.toString(), value));
    }

    if (raw is String && raw.isNotEmpty) {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      if (decoded is Map) {
        return decoded.map((key, value) => MapEntry(key.toString(), value));
      }
    }

    return <String, dynamic>{};
  }

  static double _readNumber(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is num) return value.toDouble();
      if (value is String) {
        final parsed = double.tryParse(value);
        if (parsed != null) return parsed;
      }
    }
    return 0;
  }
}
