import 'package:equatable/equatable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_filter_provider.g.dart';

class SearchFilterState extends Equatable {
  final String? searchQuery;
  final int? craftId;
  final String? city;
  final double? minRating;
  final bool onlyAvailable;
  final bool onlyVerified;

  const SearchFilterState({
    this.searchQuery,
    this.craftId,
    this.city,
    this.minRating,
    this.onlyAvailable = false,
    this.onlyVerified = false,
  });

  SearchFilterState copyWith({
    String? Function()? searchQuery,
    int? Function()? craftId,
    String? Function()? city,
    double? Function()? minRating,
    bool? onlyAvailable,
    bool? onlyVerified,
  }) {
    return SearchFilterState(
      searchQuery: searchQuery != null ? searchQuery() : this.searchQuery,
      craftId: craftId != null ? craftId() : this.craftId,
      city: city != null ? city() : this.city,
      minRating: minRating != null ? minRating() : this.minRating,
      onlyAvailable: onlyAvailable ?? this.onlyAvailable,
      onlyVerified: onlyVerified ?? this.onlyVerified,
    );
  }

  @override
  List<Object?> get props => [
    searchQuery,
    craftId,
    city,
    minRating,
    onlyAvailable,
    onlyVerified,
  ];
}

@riverpod
class SearchFilter extends _$SearchFilter {
  @override
  SearchFilterState build() {
    return const SearchFilterState();
  }

  void setSearchQuery(String? query) => state = state.copyWith(
    searchQuery: () => query?.isEmpty == true ? null : query,
  );
  void setCraftId(int? id) => state = state.copyWith(craftId: () => id);
  void setCity(String? city) => state = state.copyWith(city: () => city);
  void setMinRating(double? rating) =>
      state = state.copyWith(minRating: () => rating);
  void toggleAvailable(bool val) => state = state.copyWith(onlyAvailable: val);
  void toggleVerified(bool val) => state = state.copyWith(onlyVerified: val);

  void reset() => state = const SearchFilterState();
}
