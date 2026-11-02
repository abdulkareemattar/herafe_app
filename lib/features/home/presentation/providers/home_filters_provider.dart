import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_filters_provider.g.dart';

@riverpod
class HomeCity extends _$HomeCity {
  @override
  String? build() => null;

  void setCity(String? city) => state = city;
}

@riverpod
class HomeCraft extends _$HomeCraft {
  @override
  int? build() => null;

  void setCraft(int? craftId) => state = craftId;
}
