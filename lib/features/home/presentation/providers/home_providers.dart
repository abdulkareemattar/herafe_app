import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_providers.g.dart';

class CategoryEntity {
  final String id;
  final String name;
  final String iconUrl;

  const CategoryEntity({required this.id, required this.name, required this.iconUrl});
}

class CraftsmanEntity {
  final String id;
  final String name;
  final String profession;
  final double rating;
  final String priceStartingFrom;
  final String imageUrl;

  const CraftsmanEntity({
    required this.id,
    required this.name,
    required this.profession,
    required this.rating,
    required this.priceStartingFrom,
    required this.imageUrl,
  });
}

@riverpod
Future<List<CategoryEntity>> categories(Ref ref) async {
  // Simulate network delay
  await Future.delayed(const Duration(seconds: 1));
  
  // Return empty list as per real data (no dummy data)
  return [];
}

@riverpod
Future<List<CraftsmanEntity>> topCraftsmen(Ref ref) async {
  // Simulate network delay
  await Future.delayed(const Duration(seconds: 1));
  
  // Return empty list as per real data (no dummy data)
  return [];
}
