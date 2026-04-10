import 'dart:io';

void main() {
  final file = File('lib/features/craftsmen/presentation/screens/craftsman_details_screen.dart');
  var content = file.readAsStringSync();
  content = content.replaceAll('ref.watch(craftsmenProvider(widget.craftsmanId))', 'ref.watch(craftsmenProvider)');
  content = content.replaceAll('return CraftsmanSummaryEntity(', 'return CraftsmanSummaryEntity(userId: widget.craftsmanId, city: "„œÌ‰… €Ì— „Õœœ…", priceStarts: 0.0, avgRating: 5.0,');
  content = content.replaceAll('phoneNumber: ', '// phoneNumber: ');
  content = content.replaceAll('rating: ', '// rating: ');
  content = content.replaceAll('reviewsCount: ', '// reviewsCount: ');
  content = content.replaceAll('latitude: ', '// latitude: ');
  content = content.replaceAll('longitude: ', '// longitude: ');
  content = content.replaceAll('.rating.toString()', '.avgRating.toString()');
  content = content.replaceAll('.reviewsCount.toString()', '.totalReviews.toString()');
  content = content.replaceAll('item.title,', 'item.description ?? "»œÊ‰ ⁄‰Ê«‰",');
  
  file.writeAsStringSync(content);
}
