enum AnalyticsTimeFilter { currentMonth, last3Months, yearly }

extension AnalyticsTimeFilterX on AnalyticsTimeFilter {
  String get dbValue {
    switch (this) {
      case AnalyticsTimeFilter.currentMonth:
        return 'month';
      case AnalyticsTimeFilter.last3Months:
        return 'last_3_months';
      case AnalyticsTimeFilter.yearly:
        return 'year';
    }
  }
}
