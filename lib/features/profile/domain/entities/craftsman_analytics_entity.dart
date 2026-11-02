import 'package:equatable/equatable.dart';

class DailyEarningsPointEntity extends Equatable {
  final DateTime date;
  final double amount;

  const DailyEarningsPointEntity({required this.date, required this.amount});

  @override
  List<Object?> get props => [date, amount];
}

class CraftsmanAnalyticsEntity extends Equatable {
  final double currentMonthEarnings;
  final double growthPercentage;
  final double completionRate;
  final double repeatCustomersPercentage;
  final double pendingRevenue;
  final List<DailyEarningsPointEntity> dailyEarnings;

  const CraftsmanAnalyticsEntity({
    required this.currentMonthEarnings,
    required this.growthPercentage,
    required this.completionRate,
    required this.repeatCustomersPercentage,
    required this.pendingRevenue,
    required this.dailyEarnings,
  });

  factory CraftsmanAnalyticsEntity.empty() {
    return const CraftsmanAnalyticsEntity(
      currentMonthEarnings: 0,
      growthPercentage: 0,
      completionRate: 0,
      repeatCustomersPercentage: 0,
      pendingRevenue: 0,
      dailyEarnings: <DailyEarningsPointEntity>[],
    );
  }

  @override
  List<Object?> get props => [
    currentMonthEarnings,
    growthPercentage,
    completionRate,
    repeatCustomersPercentage,
    pendingRevenue,
    dailyEarnings,
  ];
}
